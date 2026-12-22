import AppKit
import BmuxSettings

extension AgentSessionWebRendererCoordinator {
    /// Recheck the authoritative binding after the asynchronous read. The page
    /// supplies a relative filename, never the directory or editor scheme.
    func openChatFile(_ request: AgentSessionBridgeRequest) async throws {
        let session = try request.requiredString("sessionId")
        let path = try request.requiredRawString("path")
        guard isTerminalChatVisible, let snapshot = await terminalChatSnapshot?(),
              isTerminalChatVisible, snapshot["sessionId"] as? String == session,
              snapshot["workspaceId"] as? String == workspaceId.uuidString,
              snapshot["surfaceId"] as? String == panelId.uuidString,
              let directory = snapshot["directory"] as? String,
              let workspace = AppDelegate.shared?.workspaceContainingPanel(
                panelId: panelId, preferredWorkspaceId: workspaceId
              )?.workspace, workspace.id == workspaceId,
              workspace.remoteConfiguration == nil, !workspace.isRemoteTmuxMirror,
              let target = ChatFileTarget(directory: directory, path: path,
                line: request.params["line"] as? Int, column: request.params["column"] as? Int,
                endLine: request.params["endLine"] as? Int)
        else { throw AgentSessionBridgeError.invalidRequest }

        let key = FileEditorCatalogSection().chatLinks
        let editor = UserDefaults.standard.string(forKey: key.userDefaultsKey) ?? key.defaultValue
        if let uri = target.editorURL(scheme: editor) {
            guard NSWorkspace.shared.open(uri) else { throw AgentSessionBridgeError.invalidRequest }
        } else {
            guard let preview = workspace.openOrFocusFilePreviewSplit(from: panelId, filePath: target.url.path) else {
                throw AgentSessionBridgeError.invalidRequest
            }
            preview.revealChatTarget(target)
        }
    }
}
