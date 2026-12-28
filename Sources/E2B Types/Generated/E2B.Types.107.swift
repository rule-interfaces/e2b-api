import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildStatusReason: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var step: String?
        @Named("logEntries")
        public var logEntries: [E2B.BuildLogEntry]?

        public init(message: String, step: String? = nil, logEntries: [E2B.BuildLogEntry]? = nil) {
            self.message = message
            self.step = step
            self.logEntries = logEntries
        }
    }
}
