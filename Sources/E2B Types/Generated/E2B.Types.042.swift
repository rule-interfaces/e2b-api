import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotInfo: Hashable, Sendable, JSON.Coded {
        @Named("snapshotID")
        public var snapshotId: String
        public var names: [String]

        public init(snapshotId: String, names: [String]) {
            self.snapshotId = snapshotId
            self.names = names
        }
    }
}
