import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [E2B.ListedBuild]
        @Named("nextCursor")
        public var nextCursor: String?

        public init(data: [E2B.ListedBuild], nextCursor: String? = nil) {
            self.data = data
            self.nextCursor = nextCursor
        }
    }
}
