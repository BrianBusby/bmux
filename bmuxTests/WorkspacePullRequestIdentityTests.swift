import Foundation
import Testing
import Combine
import BMUXAgentLaunch
import BmuxSidebar

#if canImport(bmux_DEV)
@testable import bmux_DEV
#elseif canImport(bmux)
@testable import bmux
#endif

@MainActor
@Suite(.serialized)
struct WorkspacePullRequestIdentityTests {
    @Test func truncatedAssistantLinkDoesNotReplaceUserPullRequest() throws {
        let manager = TabManager()
        let workspace = manager.tabs[0]
        let panelId = try #require(workspace.focusedPanelId)
        let target = "https://github.com/CompanyCam/Company-Cam-API/pull/32662"
        _ = manager.handlePromptSubmit(workspaceId: workspace.id, message: "review \(target)", surfaceId: panelId, iMessageModeEnabled: false)
        let event = WorkstreamEvent(sessionId: "test", hookEventName: .stop, source: "codex", workspaceId: workspace.id.uuidString, context: WorkstreamContext(assistantPreamble: "See https://github.com/CompanyCam/Company-Cam-API/pull/3…"))
        _ = manager.handleAssistantFinalMessage(workspaceId: workspace.id, message: event.assistantFinalMessageForWorkspaceSidebar(), surfaceId: panelId, iMessageModeEnabled: false)
        #expect(workspace.panelPullRequests[panelId]?.url.absoluteString == target)
        #expect(Workspace.submittedPromptPullRequestMention(from: "https://github.com/a/b/pull/3…") == nil)
        #expect(Workspace.submittedPromptPullRequestNumber(from: "PR #3...") == nil)
    }

    @Test func truncatedAssistantLinkWithoutTranscriptDoesNotCreatePullRequest() throws {
        let manager = TabManager()
        let workspace = manager.tabs[0]
        let panelId = try #require(workspace.focusedPanelId)
        let event = WorkstreamEvent(sessionId: "test", hookEventName: .stop, source: "codex", workspaceId: workspace.id.uuidString, context: WorkstreamContext(assistantPreamble: "See https://github.com/example/repo/pull/3…"))
        _ = manager.handleAssistantFinalMessage(workspaceId: workspace.id, message: event.assistantFinalMessageForWorkspaceSidebar(), surfaceId: panelId, iMessageModeEnabled: false)
        #expect(workspace.panelPullRequests[panelId] == nil)
    }

    @Test func assistantCannotSwitchUserSelectedPullRequestButLaterPromptCan() throws {
        let manager = TabManager()
        let workspace = manager.tabs[0]
        let panelId = try #require(workspace.focusedPanelId)
        let first = "https://github.com/example/repo/pull/32662"
        let second = "https://github.com/example/repo/pull/42"
        _ = manager.handlePromptSubmit(workspaceId: workspace.id, message: "review \(first)", surfaceId: panelId, iMessageModeEnabled: false)
        _ = manager.handleAssistantFinalMessage(workspaceId: workspace.id, message: "Related: \(second)", surfaceId: panelId, iMessageModeEnabled: false)
        #expect(workspace.panelPullRequests[panelId]?.url.absoluteString == first)
        _ = manager.handlePromptSubmit(workspaceId: workspace.id, message: "review \(second)", surfaceId: panelId, iMessageModeEnabled: false)
        #expect(workspace.panelPullRequests[panelId]?.url.absoluteString == second)
    }

    @Test func savedPromptRepairsPreviouslyIncorrectPullRequest() throws {
        let manager = TabManager()
        let workspace = manager.tabs[0]
        let panelId = try #require(workspace.focusedPanelId)
        let target = "https://github.com/example/repo/pull/32662"
        _ = manager.handlePromptSubmit(workspaceId: workspace.id, message: "review \(target)", surfaceId: panelId, iMessageModeEnabled: false)
        _ = workspace.recordSubmittedPullRequestMention("https://github.com/example/repo/pull/3", surfaceId: panelId)
        #expect(workspace.panelPullRequests[panelId]?.number == 3)
        _ = manager.handleAssistantFinalMessage(workspaceId: workspace.id, message: "Finished reviewing.", surfaceId: panelId, iMessageModeEnabled: false)
        #expect(workspace.panelPullRequests[panelId]?.url.absoluteString == target)
    }

    @Test func assistantCanUpdateItsOwnPullRequestWhenUserDidNotSelectOne() throws {
        let manager = TabManager()
        let workspace = manager.tabs[0]
        let panelId = try #require(workspace.focusedPanelId)
        let first = "https://github.com/example/repo/pull/41"
        let second = "https://github.com/example/repo/pull/42"
        _ = manager.handlePromptSubmit(workspaceId: workspace.id, message: "create a PR", surfaceId: panelId, iMessageModeEnabled: false)
        _ = manager.handleAssistantFinalMessage(workspaceId: workspace.id, message: first, surfaceId: panelId, iMessageModeEnabled: false)
        _ = manager.handleAssistantFinalMessage(workspaceId: workspace.id, message: second, surfaceId: panelId, iMessageModeEnabled: false)
        #expect(workspace.panelPullRequests[panelId]?.url.absoluteString == second)
    }

    @Test func assistantFinalMessageUsesCodexTranscriptPullRequestMentionWhenHookMessageOmitsIt() throws {
        let manager = TabManager()
        let workspace = manager.tabs[0]
        let panelId = try #require(workspace.focusedPanelId)
        let tempDir = FileManager.default.temporaryDirectory
            .appendingPathComponent("bmux-codex-pr-transcript-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: tempDir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: tempDir) }
        let transcriptURL = tempDir.appendingPathComponent("rollout-session.jsonl")
        let transcript = try Self.codexTranscriptMessageLine(
            role: "assistant",
            text: "I reviewed https://github.com/CompanyCam/companycam-mobile/pull/10379 and found the failing tab update path."
        ) + "\n"
        try transcript.write(to: transcriptURL, atomically: true, encoding: .utf8)
        let event = WorkstreamEvent(
            sessionId: "codex-session",
            hookEventName: .stop,
            source: "codex",
            workspaceId: workspace.id.uuidString,
            surfaceId: panelId.uuidString,
            transcriptPath: transcriptURL.path,
            context: WorkstreamContext(assistantPreamble: "I reviewed the PR and found the issue.")
        )

        let outcome = try #require(
            manager.handleAssistantFinalMessage(
                workspaceId: workspace.id,
                message: event.assistantFinalMessageForWorkspaceSidebar(),
                surfaceId: panelId,
                iMessageModeEnabled: false
            )
        )

        #expect(!outcome.messageRecorded)
        #expect(!outcome.reordered)
        let pullRequest = try #require(workspace.panelPullRequests[panelId])
        #expect(pullRequest.number == 10379)
        #expect(pullRequest.url.absoluteString == "https://github.com/CompanyCam/companycam-mobile/pull/10379")
        #expect(workspace.sidebarPullRequestsInDisplayOrder().map(\.number) == [10379])
    }

    @Test func truncatedHookLinkUsesCompleteTranscript() throws {
        let transcriptURL = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: transcriptURL) }
        let target = "https://github.com/CompanyCam/Company-Cam-API/pull/32662"
        let transcript = try Self.codexTranscriptMessageLine(role: "assistant", text: "Reviewed \(target)") + "\n"
        try transcript.write(to: transcriptURL, atomically: true, encoding: .utf8)
        let event = WorkstreamEvent(sessionId: "test", hookEventName: .stop, source: "codex", workspaceId: UUID().uuidString, transcriptPath: transcriptURL.path, context: WorkstreamContext(assistantPreamble: "Reviewed https://github.com/CompanyCam/Company-Cam-API/pull/3…"))
        #expect(event.assistantFinalMessageForWorkspaceSidebar() == "Reviewed \(target)")
    }

    private static func codexTranscriptMessageLine(role: String, text: String) throws -> String {
        let blockType = role == "assistant" ? "output_text" : "input_text"
        return try codexTranscriptLine(
            type: "response_item",
            payload: [
                "type": "message",
                "role": role,
                "content": [
                    ["type": blockType, "text": text],
                ],
            ]
        )
    }

    private static func codexTranscriptLine(
        type: String,
        payload: [String: Any],
        timestamp: String = "2026-06-11T21:38:05.381Z"
    ) throws -> String {
        let data = try JSONSerialization.data(withJSONObject: [
            "timestamp": timestamp,
            "type": type,
            "payload": payload,
        ])
        return String(decoding: data, as: UTF8.self)
    }
}
