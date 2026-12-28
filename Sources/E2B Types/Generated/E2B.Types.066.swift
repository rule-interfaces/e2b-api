import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBuildCancelResult: Hashable, Sendable, JSON.Coded {
        @Named("cancelledCount")
        public var cancelledCount: Int64
        @Named("failedCount")
        public var failedCount: Int64

        public init(cancelledCount: Int64, failedCount: Int64) {
            self.cancelledCount = cancelledCount
            self.failedCount = failedCount
        }
    }
}
