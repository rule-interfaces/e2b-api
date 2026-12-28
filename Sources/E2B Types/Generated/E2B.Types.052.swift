public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateBuildLogsResponse: Hashable, Sendable, JSON.Coded {
        public var logs: [E2B.BuildLogEntry]

        public init(logs: [E2B.BuildLogEntry]) {
            self.logs = logs
        }
    }
}
