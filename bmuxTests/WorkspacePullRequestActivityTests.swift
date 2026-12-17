import Foundation
import Testing
import BmuxSidebar
import ProvenanceEngineContracts
import ProvenanceEngineSDK

#if canImport(bmux_DEV)
@testable import bmux_DEV
#elseif canImport(bmux)
@testable import bmux
#endif

@MainActor
@Suite(.serialized)
struct WorkspacePullRequestActivityTests {
    @Test func workspaceRetainsPullRequestsInMostRecentMentionOrderAcrossRestore() throws {
        let manager = TabManager()
        let workspace = manager.tabs[0]
        let first = "https://github.com/example/project/pull/101"
        let second = "https://github.com/example/project/pull/102"
        _ = manager.handlePromptSubmit(workspaceId: workspace.id, message: "Review \(first) and \(second)", iMessageModeEnabled: false)
        #expect(workspace.sidebarPullRequestsInDisplayOrder().map(\.number) == [102, 101])
        _ = manager.handleAssistantFinalMessage(workspaceId: workspace.id, message: "Updated \(first)", iMessageModeEnabled: false)
        #expect(workspace.sidebarPullRequestsInDisplayOrder().map(\.number) == [101, 102])
        let snapshot = workspace.sessionSnapshot(includeScrollback: false)
        let restored = manager.addWorkspace(select: false)
        restored.restoreSessionSnapshot(snapshot)
        #expect(restored.sidebarPullRequestsInDisplayOrder().map(\.number) == [101, 102])
    }

    @Test func restoredPullRequestKeepsMergedMetadata() throws {
        let manager = TabManager()
        let workspace = manager.tabs[0]
        let panel = try #require(workspace.focusedPanelId)
        let url = try #require(URL(string: "https://github.com/example/project/pull/101"))
        workspace.recordPullRequestActivity(in: url.absoluteString)
        workspace.updatePanelPullRequest(panelId: panel, number: 101, title: "Fix the roof", label: "PR", url: url, ownerLogin: "reviewer", status: .merged)
        let snapshot = workspace.sessionSnapshot(includeScrollback: false)
        let restored = manager.addWorkspace(select: false)
        restored.restoreSessionSnapshot(snapshot)
        let row = try #require(restored.sidebarPullRequestsInDisplayOrder().first)
        #expect(row.status == .merged)
        #expect(row.title == "Fix the roof")
        #expect(row.ownerLogin == "reviewer")
    }

    @Test func olderConversationEvidenceDoesNotDisplaceNewerPullRequest() {
        let manager = TabManager()
        let workspace = manager.tabs[0]
        let first = "https://github.com/example/project/pull/101"
        let second = "https://github.com/example/project/pull/102"
        workspace.recordPullRequestActivity(in: first, at: Date(timeIntervalSince1970: 20))
        workspace.recordPullRequestActivity(in: second, at: Date(timeIntervalSince1970: 30))
        workspace.recordPullRequestActivity(in: first, at: Date(timeIntervalSince1970: 10))
        #expect(workspace.sidebarPullRequestsInDisplayOrder().map(\.number) == [102, 101])
    }

    @Test func knownBarePullRequestMentionUpdatesItsPosition() {
        let workspace = TabManager().tabs[0]
        workspace.recordPullRequestActivity(in: "https://github.com/example/project/pull/101", at: Date(timeIntervalSince1970: 10))
        workspace.recordPullRequestActivity(in: "https://github.com/example/project/pull/102", at: Date(timeIntervalSince1970: 20))
        workspace.recordPullRequestActivity(in: "Please revisit PR #101", at: Date(timeIntervalSince1970: 30))
        #expect(workspace.sidebarPullRequestsInDisplayOrder().map(\.number) == [101, 102])
    }

    @Test func retainedSessionEvidenceRecoversReferencesFromEarlierTurns() async throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        let client = try ProvenanceEngineClientFactory().sqliteClient(databaseURL: directory.appendingPathComponent("history.sqlite"))
        let workspaceID = UUID()
        let start = Date(timeIntervalSince1970: 1_700_000_000)
        let session = ProvenanceSessionRecord(id: "session-a", agentKind: "codex", workspaceID: workspaceID.uuidString,
            status: "completed", startedAt: start, updatedAt: start)
        let sessionEvent = ProvenanceEvent(eventType: .sessionObserved, timestamp: start,
            sessionID: session.id, source: .observed, confidence: .high, payload: .init(session: session))
        _ = try await client.appendEvent(.init(event: sessionEvent))
        for number in 1...2 {
            let time = start.addingTimeInterval(Double(number))
            let turn = ProvenanceCodingAgentTurnRecord(id: "turn-\(number)", sessionID: session.id,
                provider: "codex", providerTurnID: "native-\(number)", status: "completed", updatedAt: time,
                source: .observed, confidence: .high)
            let turnEvent = ProvenanceEvent(eventType: .codingAgentTurnObserved, timestamp: time,
                sessionID: session.id, source: .observed, confidence: .high, payload: .init(codingAgentTurn: turn))
            _ = try await client.appendEvent(.init(event: turnEvent))
            let prompt = ProvenanceCodingAgentPromptRecord(id: "prompt-\(number)", sessionID: session.id,
                turnID: turn.id, provider: "codex", text: "Review https://github.com/example/project/pull/\(number) private context",
                submittedAt: time, source: .observed, confidence: .high)
            let promptEvent = ProvenanceEvent(eventType: .codingAgentPromptSubmitted, timestamp: time,
                sessionID: session.id, source: .observed, confidence: .high, payload: .init(codingAgentPrompt: prompt))
            _ = try await client.appendEvent(.init(event: promptEvent))
        }
        let evidence = try await WorkProvenanceWorkspaceArchiveService(client: client)
            .pullRequestConversationEvidence(stableWorkspaceID: workspaceID)
        #expect(evidence.map(\.1) == ["https://github.com/example/project/pull/1", "https://github.com/example/project/pull/2"])
    }

    @Test func pullRequestCommandMovesKnownPullRequestToTop() {
        let workspace = TabManager().tabs[0]
        workspace.recordPullRequestActivity(in: "https://github.com/example/project/pull/101", at: Date(timeIntervalSince1970: 10))
        workspace.recordPullRequestActivity(in: "https://github.com/example/project/pull/102", at: Date(timeIntervalSince1970: 20))
        workspace.recordPullRequestActivity(in: "gh pr checkout 101", at: Date(timeIntervalSince1970: 30))
        #expect(workspace.sidebarPullRequestsInDisplayOrder().map(\.number) == [101, 102])
    }

    @Test func metadataRefreshDoesNotChangeActivityOrder() throws {
        let workspace = TabManager().tabs[0]
        let panel = try #require(workspace.focusedPanelId)
        let first = try #require(URL(string: "https://github.com/example/project/pull/101"))
        workspace.recordPullRequestActivity(in: first.absoluteString, at: Date(timeIntervalSince1970: 10))
        workspace.recordPullRequestActivity(in: "https://github.com/example/project/pull/102", at: Date(timeIntervalSince1970: 20))
        workspace.updatePanelPullRequest(panelId: panel, number: 101, title: "Updated title", label: "PR", url: first, status: .merged)
        #expect(workspace.sidebarPullRequestsInDisplayOrder().map(\.number) == [102, 101])
        #expect(workspace.sidebarPullRequestsInDisplayOrder().last?.status == .merged)
    }

    @Test func githubURLCaseVariantsReferToTheSamePullRequest() {
        let workspace = TabManager().tabs[0]
        workspace.recordPullRequestActivity(in: "https://github.com/Example/Project/pull/101", at: Date(timeIntervalSince1970: 10))
        workspace.recordPullRequestActivity(in: "https://github.com/example/project/pull/101", at: Date(timeIntervalSince1970: 20))
        #expect(workspace.sidebarPullRequestsInDisplayOrder().map(\.number) == [101])
    }

    @Test func ambiguousBarePullRequestMentionDoesNotGuessRepository() {
        let workspace = TabManager().tabs[0]
        workspace.recordPullRequestActivity(in: "https://github.com/example/first/pull/101", at: Date(timeIntervalSince1970: 10))
        workspace.recordPullRequestActivity(in: "https://github.com/example/second/pull/101", at: Date(timeIntervalSince1970: 20))
        workspace.recordPullRequestActivity(in: "Please revisit PR #101", at: Date(timeIntervalSince1970: 30))
        #expect(workspace.sidebarPullRequestsInDisplayOrder().map { $0.url.path } == ["/example/second/pull/101", "/example/first/pull/101"])
    }

}
