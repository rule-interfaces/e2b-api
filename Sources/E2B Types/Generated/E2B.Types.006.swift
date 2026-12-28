import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSearchResponse: Hashable, Sendable, JSON.Coded {
        public var data: [E2B.Template]
        @Named("nextCursor")
        public var nextCursor: String?

        public init(data: [E2B.Template], nextCursor: String? = nil) {
            self.data = data
            self.nextCursor = nextCursor
        }
    }
}
