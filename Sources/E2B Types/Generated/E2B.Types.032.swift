import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxLogs: Hashable, Sendable, JSON.Coded {
        public var logs: [E2B.SandboxLog]
        @Named("logEntries")
        public var logEntries: [E2B.SandboxLogEntry]

        public init(logs: [E2B.SandboxLog], logEntries: [E2B.SandboxLogEntry]) {
            self.logs = logs
            self.logEntries = logEntries
        }
    }
}
