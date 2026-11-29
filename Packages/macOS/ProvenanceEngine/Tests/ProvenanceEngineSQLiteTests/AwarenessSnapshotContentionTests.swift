import Foundation
import ProvenanceEngineContracts
@testable import ProvenanceEngineSQLite
import Testing

#if DEBUG
@Suite struct AwarenessSnapshotContentionTests {
    @Test(arguments: [false, true], [false, true])
    func retriesStaleOutcomeSnapshotBeforeWriting(prepared: Bool, nested: Bool) throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent("pe-retry-snapshot-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: directory) }
        let url = directory.appendingPathComponent("provenance.sqlite")
        let reader = try ProvenanceSQLiteDatabase(url: url)
        let writer = try ProvenanceSQLiteDatabase(url: url)
        try reader.execute("CREATE TABLE fixture (value INTEGER)")
        var attempts = 0
        let readAndWrite = {
            attempts += 1
            let query = try reader.prepare("SELECT COUNT(*) FROM fixture")
            defer { query.finalize() }
            guard try query.step() else { throw ProvenanceSQLiteError.sqlite(message: "missing fixture count") }
            let count = query.int(at: 0)
            if attempts == 1 { try writer.execute("INSERT INTO fixture VALUES (1)") }
            if prepared {
                let insert = try reader.prepare("INSERT INTO fixture VALUES (2)")
                defer { insert.finalize() }
                _ = try insert.step()
            } else {
                try reader.execute("INSERT INTO fixture VALUES (2)")
            }
            return count
        }
        let count = try reader.withReadSnapshotRetryingWrites {
            if nested { return try reader.withReadSnapshotRetryingWrites(readAndWrite) }
            return try readAndWrite()
        }
        #expect(attempts == 2)
        #expect(count == 1)
    }

}

// The pre-fix reader used this snapshot operation without a retry.
private extension ProvenanceSQLiteDatabase {
    func withReadSnapshotRetryingWrites<T>(_ body: () throws -> T) throws -> T {
        try withReadSnapshot(body)
    }
}
#endif
