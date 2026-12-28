import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("isBanned")
        public var isBanned: Bool
        @Named("isBlocked")
        public var isBlocked: Bool
        @Named("blockedReason")
        public var blockedReason: String?

        public init(isBanned: Bool, isBlocked: Bool, blockedReason: String? = nil) {
            self.isBanned = isBanned
            self.isBlocked = isBlocked
            self.blockedReason = blockedReason
        }
    }
}
