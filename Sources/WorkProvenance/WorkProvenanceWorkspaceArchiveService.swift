import Foundation
import ProvenanceEngineContracts

/// Reads Explorer history facts and captures display metadata at workspace close.
actor WorkProvenanceWorkspaceArchiveService {
    private let client: any ProvenanceEngineClient

    init(client: any ProvenanceEngineClient) {
        self.client = client
    }

    /// Reads every retained archive page without imposing a UI-sized history cap.
    func archivedWorkspaces() async throws -> [ProvenanceArchivedWorkspaceRecord] {
        var records: [ProvenanceArchivedWorkspaceRecord] = []
        var cursor: String?
        var seenCursors: Set<String> = []
        repeat {
            try Task.checkCancellation()
            let page = try await client.archivedWorkspaces(.init(limit: 500, cursor: cursor))
            records.append(contentsOf: page.records)
            cursor = page.nextCursor
            if let cursor, !seenCursors.insert(cursor).inserted {
                throw WorkspaceArchivePaginationError.repeatedCursor
            }
        } while cursor != nil
        return records
    }

    /// Reads one bounded page of retained workspace identities with session evidence.
    func workspacesWithSessions(cursor: String? = nil) async throws -> ProvenanceWorkspaceHistoryPageResponse {
        try Task.checkCancellation()
        return try await client.workspaceHistory(.init(limit: 25, cursor: cursor))
    }

    /// Reads compact filter metadata independently of the cursor-paged history rows.
    func workspaceHistoryFacets() async throws -> [ProvenanceWorkspaceHistoryFacet] {
        try await client.workspaceHistoryFacets().facets
    }

    /// Resolves stable repository identities to names already recorded by Provenance Engine.
    func repositoryNames(for repositoryIDs: Set<String>) async throws -> [String: String] {
        var names: [String: String] = [:]
        for repositoryID in repositoryIDs.sorted() {
            try Task.checkCancellation()
            guard let repository = try await client.worktrees(.init(
                repositoryID: repositoryID, limit: 1)).worktrees.first?.repository else { continue }
            let slugName = repository.remoteSlug?.split(separator: "/").last.map(String.init)
            let pathName = URL(fileURLWithPath: repository.path).lastPathComponent
            let name = slugName.flatMap { $0.isEmpty ? nil : $0 } ?? pathName
            if !name.isEmpty { names[repositoryID] = name }
        }
        return names
    }

    func workspaceSessions(
        stableWorkspaceID: UUID,
        limit: Int = 25,
        cursor: String? = nil
    ) async throws -> ProvenanceWorkspaceSessionPageResponse {
        try await client.workspaceSessions(.init(
            workspaceID: stableWorkspaceID.uuidString,
            limit: limit,
            cursor: cursor
        ))
    }

    /// Returns retained conversation evidence for workspace PR history. PE may report partial coverage.
    func pullRequestConversationEvidence(stableWorkspaceID: UUID) async throws -> [(Date, String)] {
        var evidence: [(Date, String)] = []
        var cursor: String?
        var seenCursors: Set<String> = []
        repeat {
            try Task.checkCancellation()
            let page = try await workspaceSessions(stableWorkspaceID: stableWorkspaceID, limit: 100, cursor: cursor)
            guard page.workspaceID.caseInsensitiveCompare(stableWorkspaceID.uuidString) == .orderedSame else {
                throw WorkspaceArchivePaginationError.workspaceIdentityMismatch
            }
            for session in page.sessions {
                try Task.checkCancellation()
                let response = try await client.factualSessionProjection(.init(sessionID: session.id, turnLimit: 1))
                guard response.sessionID == session.id, let snapshot = response.snapshot,
                      snapshot.session.id == session.id else { continue }
                func collect(_ turn: ProvenanceFactualSessionProjectionTurnSnapshot) {
                    if let prompt = turn.submittedPrompt, let mentions = Self.pullRequestMentionText(prompt.text) {
                        evidence.append((prompt.submittedAt, mentions))
                    }
                    evidence.append(contentsOf: turn.assistantMessages.compactMap { message in
                        Self.pullRequestMentionText(message.text).map { (message.completedAt, $0) }
                    })
                    evidence.append(contentsOf: turn.completedCommands.compactMap { command in
                        Self.pullRequestMentionText(command.command).map { (command.completedAt, $0) }
                    })
                }
                var loaded = Set(snapshot.turns.map { $0.turn.id })
                snapshot.turns.forEach(collect)
                if let latest = snapshot.latestTurn, loaded.insert(latest.turn.id).inserted {
                    collect(latest)
                }
                for reference in snapshot.priorTurns where !loaded.contains(reference.turnID) {
                    try Task.checkCancellation()
                    let detail = try await client.factualSessionTurnDetail(.init(turnID: reference.turnID))
                    guard detail.sessionID == session.id, let turn = detail.turnDetail,
                          turn.turn.sessionID == session.id else { continue }
                    collect(turn)
                }
            }
            cursor = page.nextCursor
            if let cursor, !seenCursors.insert(cursor).inserted { throw WorkspaceArchivePaginationError.repeatedCursor }
        } while cursor != nil
        return evidence.sorted { $0.0 < $1.0 }
    }

    private static let pullRequestMentionRegex = try? NSRegularExpression(
        pattern: #"(?i)https?://github\.com/[^/\s"'<>]+/[^/\s"'<>]+/pull/[0-9]+|\b(?:PR|pull request|pull)\s*#?\s*[0-9]+|\bgh\s+pr\s+(?:checkout|view|diff|review|merge|checks)\s+[0-9]+"#
    )

    private static func pullRequestMentionText(_ text: String) -> String? {
        guard let regex = pullRequestMentionRegex else { return nil }
        let value = text as NSString
        let matches = regex.matches(in: text, range: NSRange(location: 0, length: value.length))
        let mentions = matches.map { value.substring(with: $0.range) }
        return mentions.isEmpty ? nil : mentions.joined(separator: " ")
    }

    func sessionEvidence(sessionID: String) async throws -> (
        ProvenanceFactualSessionProjectionResponse, ProvenanceSessionOutcomeResponse
    ) {
        async let projection = client.factualSessionProjection(.init(sessionID: sessionID))
        async let outcome = client.sessionOutcome(.init(sessionID: sessionID))
        return try await (projection, outcome)
    }

    func liveFacts(stableWorkspaceID: UUID) async throws
        -> (display: ProvenanceWorkspaceDisplayRecord?, lastActivityAt: Date?) {
        let workspaceID = stableWorkspaceID.uuidString
        async let displayResponse = client.workspaceDisplay(.init(workspaceID: workspaceID))
        async let sessionResponse = client.workspaceSessions(.init(workspaceID: workspaceID, limit: 1))
        let display = try await displayResponse.display
        let sessionActivity = try await sessionResponse.sessions.first?.lastActivityAt
        return (display, [display?.lastSubmittedPromptSubmittedAt, sessionActivity].compactMap { $0 }.max())
    }

    func clearExplorerHistory(at timestamp: Date = Date()) async throws {
        try await client.clearArchivedWorkspaces(at: timestamp)
    }

    /// Repairs absent or older close events when the latest restore snapshot reached disk first.
    func recoverClosures(_ candidates: [WorkspaceArchiveRecoveryCandidate]) async throws {
        guard !candidates.isEmpty else { return }
        _ = try await recoverClosures(candidates, existing: archivedWorkspaces())
    }

    /// Reuses the archive read from an Explorer refresh; a second read is needed only after a repair.
    func recoverClosures(_ candidates: [WorkspaceArchiveRecoveryCandidate],
                         existing records: [ProvenanceArchivedWorkspaceRecord]) async throws -> Bool {
        let existing = Dictionary(uniqueKeysWithValues: records.map { ($0.id, $0) })
        var repaired = false
        for candidate in candidates where existing[candidate.stableID.uuidString]
            .map({ $0.closedAt < candidate.closedAt }) ?? true {
            try Task.checkCancellation()
            try await client.recordArchivedWorkspace(ProvenanceArchivedWorkspaceRecord(
                id: candidate.stableID.uuidString,
                title: candidate.title,
                createdAt: nil,
                closedAt: candidate.closedAt,
                lastActivityAt: nil,
                displayAtClose: nil,
                colorHex: candidate.colorHex,
                coverageCode: "close_snapshot_recovery"
            ))
            repaired = true
        }
        return repaired
    }

    func recordClosure(
        stableWorkspaceID: UUID,
        title: String,
        createdAt: Date,
        closedAt: Date,
        colorHex: String?,
        lastRecordedStatusCode: String?
    ) async throws {
        let display: ProvenanceWorkspaceDisplayRecord?
        do {
            display = try await client.workspaceDisplay(.init(workspaceID: stableWorkspaceID.uuidString)).display
        } catch {
            // A display query failure must not prevent the identity from being archived.
            StartupBreadcrumbLog.append("workspace_archive_display_read_failed", fields: [
                "workspace_id": stableWorkspaceID.uuidString,
                "error_type": String(reflecting: type(of: error)),
            ])
            display = nil
        }
        let sessionActivity: Date?
        do {
            sessionActivity = try await client.workspaceSessions(.init(
                workspaceID: stableWorkspaceID.uuidString, limit: 1
            )).sessions.first?.lastActivityAt
        } catch {
            StartupBreadcrumbLog.append("workspace_archive_session_read_failed", fields: [
                "workspace_id": stableWorkspaceID.uuidString,
                "error_type": String(reflecting: type(of: error)),
            ])
            sessionActivity = nil
        }
        let record = ProvenanceArchivedWorkspaceRecord(
            id: stableWorkspaceID.uuidString,
            title: title,
            createdAt: createdAt,
            closedAt: closedAt,
            lastActivityAt: [display?.lastSubmittedPromptSubmittedAt, sessionActivity]
                .compactMap { $0 }.max(),
            displayAtClose: display,
            colorHex: colorHex,
            coverageCode: nil,
            lastRecordedStatusCode: lastRecordedStatusCode
        )
        try await client.recordArchivedWorkspace(record)
    }
}

private enum WorkspaceArchivePaginationError: Error {
    case repeatedCursor
    case workspaceIdentityMismatch
}
