import AppKit
import SwiftUI
import BmuxAppKitSupportUI

/// Retains the styled consumer on the terminal panel; it never owns the PTY.
struct TerminalChatWebRenderer: NSViewRepresentable {
    let panel: TerminalPanel
    let reader: any TerminalChatReading
    let appearance: PanelAppearance
    let fontFamily: String
    let fontSize: CGFloat
    var matteTheme: MatteTheme? = nil
    var presentationMode: AgentSessionFactualProjectionMode = .chat
    var onStartConnectedSession: (() async throws -> Void)? = nil
    var onRequestPanelFocus: () -> Void = {}
    var onChat: () -> Void = {}
    let onTerminal: () -> Void

    func makeCoordinator() -> AgentSessionWebRendererCoordinator { panel.presentation.chatRenderer }

    func makeNSView(context: Context) -> AgentSessionWebHostView {
        AgentSessionWebHostView()
    }

    func updateNSView(_ host: AgentSessionWebHostView, context: Context) {
        let coordinator = context.coordinator
        coordinator.setTerminalChatMode(presentationMode)
        coordinator.setTerminalChatVisible(true)
        coordinator.terminalChatSnapshot = { [weak reader, weak panel] in
            guard let reader, let panel else { return ["status": "unavailable"] }
            if panel.presentation.configuredCodexLaunch?.isStarting == true { return ["status": "loading"] }
            return await reader.terminalChatSnapshot(workspaceID: panel.workspaceId, surfaceID: panel.id)
        }
        coordinator.terminalChatRawOutput = { [weak reader, weak panel] sessionID, messageID in
            guard let reader, let panel else { return nil }
            return try await reader.terminalChatRawOutput(
                workspaceID: panel.workspaceId, surfaceID: panel.id, sessionID: sessionID, messageID: messageID
            )
        }
        coordinator.onStartConnectedSession = onStartConnectedSession
        coordinator.canAutomaticallyStartConnectedSession = { [weak panel] in
            guard let panel, panel.presentation.configuredCodexLaunch == nil, !panel.isAgentHibernated,
                  !panel.surface.hasDeferredStartupWorkForBackgroundStart() else { return false }
            // A never-spawned plain shell has no process to attach to. A live
            // terminal must positively identify an idle shell, not an agent.
            guard panel.surface.surface != nil else { return true }
            guard !panel.needsConfirmClose(), let pid = panel.surface.foregroundProcessID(),
                  let executable = TerminalSSHSessionDetector.commandLineArguments(forPID: Int32(pid))?.first else { return false }
            return TerminalForegroundCommandCapture.isShellProcessName((executable as NSString).lastPathComponent)
        }
        coordinator.terminalChatDraft = { [weak reader, weak panel] request in
            guard let runtime = reader as? any TerminalChatConnecting, let panel,
                  let revision = UUID(uuidString: try request.requiredString("draftRevision")),
                  let text = request.params["text"] as? String else { throw AgentSessionBridgeError.invalidRequest }
            try runtime.updateConnectedDraft(workspaceID: panel.workspaceId, surfaceID: panel.id,
                sessionID: request.requiredString("sessionId"), revision: revision, text: text)
        }
        coordinator.terminalChatAction = { [weak reader, weak panel] request in
            guard let runtime = reader as? any TerminalChatConnecting, let panel,
                  let requestID = UUID(uuidString: try request.requiredString("requestId")) else {
                throw AgentSessionBridgeError.invalidRequest
            }
            guard let draftRevision = UUID(uuidString: try request.requiredString("draftRevision")) else { throw AgentSessionBridgeError.invalidRequest }
            return try await runtime.performConnectedAction(workspaceID: panel.workspaceId, surfaceID: panel.id,
                sessionID: request.requiredString("sessionId"), requestID: requestID,
                draftRevision: draftRevision,
                text: request.params["text"] as? String ?? "", expectedTurnID: request.params["expectedTurnId"] as? String)
        }
        coordinator.onInteractInTerminal = onTerminal
        coordinator.onOpenChat = onChat
        var chatTheme = matteTheme.map(AgentSessionWebTheme.matte) ?? .resolve(appearance: appearance)
        chatTheme.terminalFontFamily = fontFamily
        chatTheme.terminalFontSize = fontSize
        let cellPixels = panel.hostedView.surfaceView.cellSize.height
        let scale = host.window?.backingScaleFactor ?? panel.hostedView.window?.backingScaleFactor ?? NSScreen.main?.backingScaleFactor ?? 1
        if cellPixels > 0 { chatTheme.terminalLineHeight = cellPixels / scale }
        coordinator.bind(
            panelId: panel.id, workspaceId: panel.workspaceId, stableWorkspaceId: panel.workspaceId,
            workProvenanceRuntime: nil, rendererKind: .react, initialProviderID: .codex,
            workingDirectory: nil, theme: chatTheme, isFocused: false
        )
        // The surrounding pane's SwiftUI tap gesture can reassert terminal
        // focus after WebKit handles mouseDown. Reclaim panel/WebKit focus on
        // the following runloop turn, after that gesture has completed.
        let webView = coordinator.ensureWebView(onPointerDown: {})
        webView.onPointerDown = {}
        webView.onPointerUp = { [weak coordinator] in
            DispatchQueue.main.async {
                guard coordinator?.isTerminalChatVisible == true else { return }
                onRequestPanelFocus()
                coordinator?.focus()
            }
        }
        webView.underPageBackgroundColor = matteTheme?.color(.panel) ?? appearance.contentBackgroundColor
        host.onDidMoveToWindow = { [weak coordinator] in coordinator?.loadShellIfNeeded() }
        host.onGeometryChanged = { [weak coordinator] in coordinator?.flushVisiblePaintIfReady() }
        // Installing lifecycle callbacks before attachment is required when a
        // new connected workspace is mounted while its host has no window yet.
        // Otherwise the sole move-to-window event is missed and the retained
        // web view remains blank because loadShellIfNeeded correctly declines
        // to load outside a window.
        host.attachWebView(webView)
        coordinator.loadShellIfNeeded()
    }

    static func dismantleNSView(_ host: AgentSessionWebHostView, coordinator: AgentSessionWebRendererCoordinator) {
        if coordinator.webView?.superview === host {
            coordinator.setTerminalChatVisible(false)
        }
        host.detachHostedWebViewIfOwned(coordinator.webView)
        host.onDidMoveToWindow = nil
        host.onGeometryChanged = nil
    }
}
