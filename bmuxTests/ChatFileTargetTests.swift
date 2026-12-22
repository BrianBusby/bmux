import Foundation
import Testing
@testable import bmux_DEV

@Suite
struct ChatFileTargetTests {
    @Test
    func resolvesLocalFilesAndRejectsEscapes() throws {
        let files = FileManager.default
        let base = files.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let root = base.appendingPathComponent("app")
        try files.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? files.removeItem(at: base) }
        let outside = base.appendingPathComponent("app-other")
        try Data().write(to: outside)
        try files.createSymbolicLink(at: root.appendingPathComponent("escape"), withDestinationURL: outside)
        for path in ["../app-other", outside.path, "escape", "missing", "."] {
            #expect(ChatFileTarget(directory: root.path, path: path) == nil)
        }
        let name = "Menu #1.swift"
        try Data().write(to: root.appendingPathComponent(name))
        let file = try #require(ChatFileTarget(directory: root.path, path: name, line: 2, column: 2))
        #expect(file.selection(in: "abc\r\n😀title\n") == NSRange(location: 7, length: 0))
        #expect(file.editorURL(scheme: "vscode")?.absoluteString.hasSuffix("/Menu%20%231.swift:2:2") == true)
        #expect(file.editorURL(scheme: "cursor")?.host == "file")
        #expect(file.editorURL(scheme: "https") == nil)
        let lines = try #require(ChatFileTarget(directory: root.path, path: name, line: 2, endLine: 3))
        #expect(lines.selection(in: "") == nil)
        #expect(lines.selection(in: "a\nb\ncd\ne") == NSRange(location: 2, length: 4))
    }
}
