import BmuxAppKitSupportUI
import SwiftUI

/// Displays the same workspace context and link destinations as the workspace card.
struct AgentSessionWorkspaceHeaderDetails: View {
    let card: WorkspaceReferenceCardSnapshot
    let title: String?
    let description: String?
    let onOpenLink: (URL) -> Void
    @Environment(\.colorScheme) private var colorScheme
    private var theme: MatteTheme { MatteTheme(colorScheme: colorScheme) }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            ViewThatFits(in: .horizontal) {
                HStack(alignment: .firstTextBaseline, spacing: 18) { links }
                VStack(alignment: .leading, spacing: 4) { links }
            }
            if let branchStatus = card.branchStatus {
                Label(branchStatus, systemImage: "arrow.triangle.branch")
                    .font(.system(size: theme.typography(.body).pointSize, design: .monospaced))
                    .foregroundStyle(Color(nsColor: theme.color(.textSecondary)))
                    .lineLimit(2)
                    .textSelection(.enabled)
            }
            if let prompt = card.prompt?.trimmingCharacters(in: .whitespacesAndNewlines),
               !prompt.isEmpty,
               prompt != description?.trimmingCharacters(in: .whitespacesAndNewlines) {
                Text(prompt)
                    .matteTypography(.body, theme: theme)
                    .foregroundStyle(Color(nsColor: theme.color(.textSecondary)))
                    .lineLimit(3)
                    .textSelection(.enabled)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder private var links: some View {
        if let project = card.projectTitle {
            link(project, icon: "folder", url: card.projectURL)
        }
        if let ticket = card.ticketID {
            link(card.titleIsTicket && card.title != title ? "\(ticket) · \(card.title)" : ticket,
                 icon: "ticket", url: card.ticketURL)
        }
        if let pullRequest = card.pullRequestText {
            link(pullRequest, icon: "arrow.triangle.pull", url: card.pullRequestURL)
        }
        if let owner = card.ownerName {
            link(owner, icon: "person.crop.circle", url: card.ownerURL)
        }
        if card.hasActiveAIWork {
            let label = String(localized: "sidebar.aiBusy.tooltip", defaultValue: "AI is running or needs input")
            TronLoadingIndicator(size: theme.layout.workspaceCardActivitySize, color: Color(nsColor: theme.color(.textSecondary)),
                                 lineWidth: theme.layout.workspaceCardActivityStroke)
                .frame(width: theme.layout.minimumHitSize, height: theme.layout.minimumHitSize)
                .safeHelp(label)
                .accessibilityLabel(label)
        }
    }

    @ViewBuilder private func link(_ text: String, icon: String, url: URL?) -> some View {
        let label = Label {
            Text(text).underline(url != nil)
        } icon: {
            Image(systemName: icon).accessibilityHidden(true)
        }
            .matteTypography(.body, theme: theme)
            .lineLimit(2)
            .truncationMode(.tail)
            .frame(minHeight: theme.layout.minimumHitSize, alignment: .leading)
        if let url {
            Button { onOpenLink(url) } label: { label }
                .buttonStyle(MatteButtonStyle(.link, theme: theme))
                .safeHelp(text)
                .accessibilityLabel(String(format: String(localized: "sidebar.project.openTooltip", defaultValue: "Open %@"), text))
        } else {
            label.foregroundStyle(Color(nsColor: theme.color(.textSecondary)))
        }
    }


}

private struct AgentSessionWorkspaceCardKey: EnvironmentKey {
    static let defaultValue: WorkspaceReferenceCardSnapshot? = nil
}

extension EnvironmentValues {
    var agentSessionWorkspaceCard: WorkspaceReferenceCardSnapshot? {
        get { self[AgentSessionWorkspaceCardKey.self] }
        set { self[AgentSessionWorkspaceCardKey.self] = newValue }
    }
}

private struct AgentSessionWorkspaceRepositoryNameKey: EnvironmentKey {
    static let defaultValue: String? = nil
}

extension EnvironmentValues {
    var agentSessionWorkspaceRepositoryName: String? {
        get { self[AgentSessionWorkspaceRepositoryNameKey.self] }
        set { self[AgentSessionWorkspaceRepositoryNameKey.self] = newValue }
    }
}
