public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxLogsV2Response: Hashable, Sendable, JSON.Coded {
        public var logs: [E2B.SandboxLogEntry]

        public init(logs: [E2B.SandboxLogEntry]) {
            self.logs = logs
        }
    }
}
