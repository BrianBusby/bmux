import BmuxAgentChat
import Foundation

extension AgentChatTranscriptService: TerminalChatReading {
    func terminalChatSnapshot(workspaceID: UUID, surfaceID: UUID) async -> [String: Any] {
        _ = await observeAgentProcessesForListing(surfaceIDs: [surfaceID], waitUpTo: .seconds(1))
        // Reconcile the stable surface against the restored workspace before
        // filtering. Workspace UUIDs are regenerated on restore, while a
        // surviving terminal retains its surface binding.
        let records = sessionRecords(workspaceID: nil).compactMap { record -> AgentChatSessionRecord? in
            guard record.surfaceID.flatMap(UUID.init(uuidString:)) == surfaceID else { return nil }
            guard record.workspaceID == workspaceID.uuidString else {
                updateSessionWorkspace(sessionID: record.sessionID, workspaceID: workspaceID.uuidString)
                return sessionRecord(sessionID: record.sessionID)
            }
            return record
        }
        let live = records.filter { $0.state != .ended }
        let candidates = live.isEmpty ? records : live
        // Never choose an agent by cwd, PID alone, or recency when the binding is ambiguous.
        guard candidates.count == 1, let record = candidates.first else {
            return ["status": "unavailable", "reason": candidates.isEmpty ? "unassociated" : "ambiguous"]
        }
        return await terminalChatSnapshot(workspaceID: workspaceID, surfaceID: surfaceID, sessionID: record.sessionID)
    }

    func terminalChatSnapshot(workspaceID: UUID, surfaceID: UUID, sessionID: String) async -> [String: Any] {
        guard let record = sessionRecord(sessionID: sessionID),
              record.workspaceID.flatMap(UUID.init(uuidString:)) == workspaceID,
              record.surfaceID.flatMap(UUID.init(uuidString:)) == surfaceID else {
            return ["status": "unavailable", "reason": "unassociated"]
        }
        guard let page = await history(sessionID: record.sessionID, beforeSeq: nil, limit: 500, refresh: true),
              let current = sessionRecord(sessionID: record.sessionID),
              current.surfaceID.flatMap(UUID.init(uuidString:)) == surfaceID,
              current.workspaceID.flatMap(UUID.init(uuidString:)) == workspaceID,
              let payload = wirePayload(page) else {
            // Identity is authoritative even when the transcript is briefly
            // unreadable. Consumers must clear a different session's cache.
            return ["status": "unavailable", "reason": "historyUnavailable",
                    "sessionId": record.sessionID, "workspaceId": workspaceID.uuidString,
                    "surfaceId": surfaceID.uuidString]
        }
        return [
            "status": current.state == .ended ? "ended" : "observed",
            "sessionId": record.sessionID,
            "workspaceId": workspaceID.uuidString,
            "surfaceId": surfaceID.uuidString,
            "history": payload,
            "directory": current.workingDirectory ?? "",
            // Transcript observation is not a provider control connection.
            "connection": "ordinaryCLITranscript",
            "controlReason": "noAttachedControlTransport"
        ]
    }
    func terminalChatRawOutput(workspaceID: UUID, surfaceID: UUID, sessionID: String, messageID: String) async throws -> String? {
        guard let record = sessionRecord(sessionID: sessionID),
              record.workspaceID.flatMap(UUID.init(uuidString:)) == workspaceID,
              record.surfaceID.flatMap(UUID.init(uuidString:)) == surfaceID,
              let page = await history(sessionID: sessionID, beforeSeq: nil, limit: 500, refresh: true),
              let current = sessionRecord(sessionID: sessionID),
              current.workspaceID.flatMap(UUID.init(uuidString:)) == workspaceID,
              current.surfaceID.flatMap(UUID.init(uuidString:)) == surfaceID,
              let message = page.messages.first(where: { $0.id == messageID }),
              case .terminal(let capture) = message.kind,
              let reference = capture.outputMetadata?.rawOutputRef else { return nil }
        return try await rawOutputStore.read(rawOutputRef: reference)?.rawOutput
    }
}
