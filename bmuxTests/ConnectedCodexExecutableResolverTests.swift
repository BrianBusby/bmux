import BmuxAgentChat
import BmuxFoundation
import Foundation
import Testing
#if canImport(bmux_DEV)
@testable import bmux_DEV
#else
@testable import bmux
#endif

@Suite struct ConnectedCodexExecutableResolverTests {
    private struct TimedOutShell: CommandRunning {
        func run(directory: String, executable: String, arguments: [String], timeout: TimeInterval?) async -> CommandResult {
            CommandResult(stdout: nil, stderr: nil, exitStatus: nil, timedOut: true, executionError: nil)
        }
    }

    @Test func managedLaunchKeepsItsExecutableAndEnvironmentWhenShellTimesOut() async throws {
        let environment = ["SHELL": "/bin/zsh", "PATH": "/usr/bin:/bin", "LANG": "en_US.UTF-8"]
        let managed = URL(fileURLWithPath: "/managed/bin/codex")
        let resolver = ConnectedCodexExecutableResolver(environment: environment, commands: TimedOutShell())

        let plan = try await resolver.resolve(workingDirectory: "/tmp", managedExecutable: managed)

        #expect(plan.executableURL == managed)
        #expect(plan.environment == environment)
    }

    @Test func shellTimeoutCannotSelectAnUnmanagedExecutable() async {
        let resolver = ConnectedCodexExecutableResolver(environment: ["SHELL": "/bin/zsh"], commands: TimedOutShell())
        await #expect(throws: CodexControlError.disconnected) {
            _ = try await resolver.resolve(workingDirectory: "/tmp")
        }
    }

    @Test func managedRuntimeSurvivesGlobalUpdateAndRemoval() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let managed = root.appendingPathComponent("managed codex")
        let global = root.appendingPathComponent("codex")
        let shell = root.appendingPathComponent("zsh")
        for executable in [managed, global, shell] {
            let script = executable == shell
                ? "#!/bin/sh\nprintf '\\000BMUX_CODEX_PATH\\000%s\\n' \"$RESOLVED_PATH\"\n"
                : "#!/bin/sh\nexit 0\n"
            try Data(script.utf8).write(to: executable)
            try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: executable.path)
        }
        let resolver = ConnectedCodexExecutableResolver(environment: ["HOME": root.path,
            "SHELL": shell.path, "RESOLVED_PATH": root.path + ":/usr/bin:/bin"])
        let first = try await resolver.resolve(workingDirectory: root.path, managedExecutable: managed)
        try Data("#!/bin/sh\necho codex-cli 0.999.0\n".utf8).write(to: global)
        let updated = try await resolver.resolve(workingDirectory: root.path, managedExecutable: managed)
        try FileManager.default.removeItem(at: global)
        let removed = try await resolver.resolve(workingDirectory: root.path, managedExecutable: managed)
        #expect([first, updated, removed].allSatisfy { $0.executableURL == managed })
        #expect(removed.environment["PATH"]?.contains("/usr/bin:/bin") == true)
    }

    @Test func newLaunchResolvesUpdatedShellSelectionInsteadOfOldStandalone() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let local = root.appendingPathComponent(".local/bin"), bun = root.appendingPathComponent(".bun/bin")
        for directory in [local, bun] {
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            let executable = directory.appendingPathComponent("codex")
            try Data("#!/bin/sh\nexit 0\n".utf8).write(to: executable)
            try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: executable.path)
        }
        let shell = root.appendingPathComponent("zsh")
        let pathFile = root.appendingPathComponent("shell-path")
        let script = #"""
        #!/bin/sh
        printf 'shell startup message\n\000BMUX_CODEX_PATH\000'
        /bin/cat "$PATH_FIXTURE"
        """#
        try Data(script.utf8).write(to: shell)
        try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: shell.path)
        let resolver = ConnectedCodexExecutableResolver(environment: ["HOME": root.path,
            "SHELL": shell.path, "PATH": local.path, "PATH_FIXTURE": pathFile.path])
        try Data("\(bun.path):\(local.path)\n".utf8).write(to: pathFile)
        let updated = try await resolver.resolve(workingDirectory: root.path)
        #expect(updated.executableURL == bun.appendingPathComponent("codex"))
        #expect(updated.environment["PATH"]?.hasPrefix(bun.path + ":") == true)
        // A long-lived app must resolve again after the user changes their shell selection.
        try Data("\(local.path):\(bun.path)\n".utf8).write(to: pathFile)
        let changed = try await resolver.resolve(workingDirectory: root.path)
        #expect(changed.executableURL == local.appendingPathComponent("codex"))
    }

    @Test func capturedPathDoesNotFallBackToAnOmittedStandaloneInstall() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let local = root.appendingPathComponent(".local/bin")
        try FileManager.default.createDirectory(at: local, withIntermediateDirectories: true)
        let executable = local.appendingPathComponent("codex")
        try Data("#!/bin/sh\nexit 0\n".utf8).write(to: executable)
        try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: executable.path)
        let shell = root.appendingPathComponent("zsh")
        try Data("#!/bin/sh\nprintf '\\000BMUX_CODEX_PATH\\000/usr/bin:/bin\\n'\n".utf8).write(to: shell)
        try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: shell.path)
        let resolver = ConnectedCodexExecutableResolver(environment: ["HOME": root.path, "SHELL": shell.path])
        await #expect(throws: AgentExecutableResolverError.self) {
            _ = try await resolver.resolve(workingDirectory: root.path)
        }
    }

    @Test(arguments: ["personal-shell", "ksh", "tcsh"])
    func validShellNamesAreNotRejectedBeforeTheyCanResolvePath(name: String) async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let executable = root.appendingPathComponent("codex")
        try Data("#!/bin/sh\nexit 0\n".utf8).write(to: executable)
        try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: executable.path)
        let shell = root.appendingPathComponent(name)
        let script = "#!/bin/sh\nprintf '\\000BMUX_CODEX_PATH\\000%s\\n' \"$RESOLVED_PATH\"\n"
        try Data(script.utf8).write(to: shell)
        try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: shell.path)
        let resolver = ConnectedCodexExecutableResolver(environment: ["HOME": root.path,
            "SHELL": shell.path, "RESOLVED_PATH": root.path])
        let plan = try await resolver.resolve(workingDirectory: root.path)
        #expect(plan.executableURL == executable)
    }

    @Test func tcshStartupConfigurationSuppliesExecutablePath() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let executable = root.appendingPathComponent("codex")
        try Data("#!/bin/sh\nexit 0\n".utf8).write(to: executable)
        try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: executable.path)
        try Data("setenv PATH \"\(root.path):/usr/bin:/bin\"\n".utf8)
            .write(to: root.appendingPathComponent(".tcshrc"))
        let resolver = ConnectedCodexExecutableResolver(environment: ["HOME": root.path,
            "SHELL": "/bin/tcsh", "PATH": "/usr/bin:/bin"])
        let plan = try await resolver.resolve(workingDirectory: root.path)
        #expect(plan.executableURL == executable)
    }

    @Test(arguments: ["./bin:/usr/bin:/bin", "bin:/usr/bin:/bin", ":/usr/bin:/bin", ""])
    func relativeAndEmptyPathEntriesUseTheProbedWorkingDirectory(path: String) async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let executableDirectory = path.hasPrefix("bin:") || path.hasPrefix("./bin:")
            ? root.appendingPathComponent("bin") : root
        try FileManager.default.createDirectory(at: executableDirectory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let executable = executableDirectory.appendingPathComponent("codex")
        try Data("#!/bin/sh\nexit 0\n".utf8).write(to: executable)
        try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: executable.path)
        let shell = root.appendingPathComponent("zsh")
        try Data("#!/bin/sh\nprintf '\\000BMUX_CODEX_PATH\\000%s\\n' \"$RESOLVED_PATH\"\n".utf8).write(to: shell)
        try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: shell.path)
        let resolver = ConnectedCodexExecutableResolver(environment: ["HOME": root.path,
            "SHELL": shell.path, "RESOLVED_PATH": path])
        let plan = try await resolver.resolve(workingDirectory: root.path)
        #expect(plan.executableURL.standardizedFileURL == executable.standardizedFileURL)
        #expect(plan.environment["PATH"]?.components(separatedBy: ":").first == executableDirectory.standardizedFileURL.path)
    }

    @Test func failedShellProbeDoesNotSilentlySelectAnOldFallback() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let shell = root.appendingPathComponent("zsh")
        try Data("#!/bin/sh\nexit 1\n".utf8).write(to: shell)
        try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: shell.path)
        let resolver = ConnectedCodexExecutableResolver(environment: ["HOME": root.path, "SHELL": shell.path])
        await #expect(throws: CodexControlError.disconnected) {
            _ = try await resolver.resolve(workingDirectory: root.path)
        }
    }
}
