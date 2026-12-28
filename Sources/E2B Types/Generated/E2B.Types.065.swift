import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminSandboxKillResult: Hashable, Sendable, JSON.Coded {
        @Named("killedCount")
        public var killedCount: Int64
        @Named("failedCount")
        public var failedCount: Int64

        public init(killedCount: Int64, failedCount: Int64) {
            self.killedCount = killedCount
            self.failedCount = failedCount
        }
    }
}
