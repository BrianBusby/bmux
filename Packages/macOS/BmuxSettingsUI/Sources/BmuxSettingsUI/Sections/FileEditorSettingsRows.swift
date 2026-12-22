import SwiftUI

struct FileEditorSettingsRows: View {
    @Binding var chatLinks: String
    @Binding var wordWrap: Bool

    var body: some View {
        SettingsCardRow(
            configurationReview: .json("fileEditor.chatLinks"),
            String(localized: "settings.app.chatLinks", defaultValue: "Open Chat File Links With")
        ) {
            Picker("", selection: $chatLinks) {
                Text(String(localized: "settings.app.chatLinks.bmux", defaultValue: "bmux File Preview")).tag("bmux")
                Text(String(localized: "settings.app.chatLinks.vscode", defaultValue: "VS Code")).tag("vscode")
                Text(String(localized: "settings.app.chatLinks.cursor", defaultValue: "Cursor")).tag("cursor")
            }
            .labelsHidden()
            .pickerStyle(.menu)
            .accessibilityIdentifier("SettingsChatFileLinksPicker")
        }
        SettingsCardDivider()

        SettingsCardRow(
            configurationReview: .json("fileEditor.wordWrap"),
            String(localized: "settings.app.fileEditorWordWrap", defaultValue: "File Editor Word Wrap"),
            subtitle: String(localized: "settings.app.fileEditorWordWrap.subtitle", defaultValue: "Wrap long lines at the editor's right edge instead of scrolling horizontally. Applies to the plain-text file editor.")
        ) {
            Toggle("", isOn: $wordWrap)
                .labelsHidden()
                .controlSize(.small)
                .accessibilityIdentifier("SettingsFileEditorWordWrapToggle")
        }
    }
}
