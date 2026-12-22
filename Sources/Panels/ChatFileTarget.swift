import Foundation

/// Resolves a relative transcript link against the native session's directory.
/// Resolve symlinks before containment checks, including intermediate directories.
struct ChatFileTarget {
    let url: URL
    let line: Int?
    let column: Int?
    let endLine: Int?

    init?(directory: String, path: String, line: Int? = nil, column: Int? = nil, endLine: Int? = nil) {
        guard directory.hasPrefix("/"), !directory.contains("\0"),
              !path.isEmpty, !path.hasPrefix("/"), !path.contains("\0"),
              !path.split(separator: "/").contains(".."),
              [line, column, endLine].compactMap({ $0 }).allSatisfy({ $0 > 0 }),
              (column == nil && endLine == nil) || line != nil,
              (endLine ?? Int.max) >= (line ?? 1),
              let root = Self.canonical(directory),
              let file = Self.canonical(root + "/" + path),
              file.utf8.starts(with: (root == "/" ? "/" : root + "/").utf8),
              let attributes = try? FileManager.default.attributesOfItem(atPath: file),
              attributes[.type] as? FileAttributeType == .typeRegular else { return nil }
        self.url = URL(fileURLWithPath: file)
        self.line = line
        self.column = column
        self.endLine = endLine
    }

    private static func canonical(_ path: String) -> String? {
        guard let resolved = realpath(path, nil) else { return nil }
        defer { free(resolved) }
        return String(validatingCString: resolved)
    }

    func editorURL(scheme: String) -> URL? {
        guard scheme == "vscode" || scheme == "cursor" else { return nil }
        var components = URLComponents()
        components.scheme = scheme
        components.host = "file"
        components.path = url.path
            + (line.map { ":\($0)" } ?? "") + (column.map { ":\($0)" } ?? "")
        return components.url
    }

    /// TextKit uses UTF-16 ranges. Columns count characters and ranges include the final line.
    func selection(in content: String) -> NSRange? {
        guard let line, !content.isEmpty else { return nil }
        let text = content as NSString
        var start = 0
        var number = 1
        var selectionStart = 0
        while start < text.length {
            var next = 0
            var end = 0
            text.getLineStart(nil, end: &next, contentsEnd: &end, for: NSRange(location: start, length: 0))
            if number == line {
                selectionStart = start
                if let column {
                    let row = text.substring(with: NSRange(location: start, length: end - start))
                    return NSRange(location: start + row.prefix(column - 1).utf16.count, length: 0)
                }
            }
            if number == (endLine ?? line) || next == text.length {
                if number < line { return NSRange(location: text.length, length: 0) }
                return NSRange(location: selectionStart, length: end - selectionStart)
            }
            start = next
            number += 1
        }
        return nil
    }
}
