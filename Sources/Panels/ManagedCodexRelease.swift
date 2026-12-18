import Foundation

/// One deliberately promoted provider release, independent of the user's CLI updater.
struct ManagedCodexRelease: Sendable {
    let version: String
    let target: String
    let archiveSHA256: String
    let archiveURL: URL

    var directoryName: String { "\(version)-\(target)" }

    static var validated: ManagedCodexRelease {
#if arch(arm64)
        let target = "aarch64-apple-darwin"
        let digest = "a039520624ee9051173c11d88c46a3623d8820e17315176586573b2d3b651f8a"
#else
        let target = "x86_64-apple-darwin"
        let digest = "6350e06b4d66e6a93bd88eb47db88a8f2081a325a67d3a76763513c8431d1870"
#endif
        let version = "0.178.0"
        return ManagedCodexRelease(version: version, target: target, archiveSHA256: digest,
            archiveURL: URL(string: "https://github.com/openai/codex/releases/download/rust-v\(version)/codex-package-\(target).tar.gz")!)
    }
}
