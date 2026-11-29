from pathlib import Path

path = Path("bmuxTests/WorkspaceRemoteConnectionTests.swift")
source = path.read_text()
old = '        guard result == 0 else {\n            throw posixError("setsockopt")\n        }\n'
new = '        guard result == 0 else {\n            let socketError = errno\n            let descriptorFlags = fcntl(fd, F_GETFD)\n            let stack = Thread.callStackSymbols.joined(separator: "\\n")\n            throw NSError(domain: NSPOSIXErrorDomain, code: Int(socketError), userInfo: [NSLocalizedDescriptionKey: "setsockopt fd=\\(fd) option=\\(option) timeout=\\(socketTimeout.tv_sec).\\(socketTimeout.tv_usec) fdFlags=\\(descriptorFlags): \\(String(cString: strerror(socketError)))\\n\\(stack)"])\n        }\n'
if source.count(old) != 1:
    raise SystemExit("Expected socket-timeout helper was not found exactly once")
path.write_text(source.replace(old, new))
