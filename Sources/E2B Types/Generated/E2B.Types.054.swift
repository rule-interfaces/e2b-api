import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateTagGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var tags: [E2B.TemplateTagGroup]
        @Named("nextCursor")
        public var nextCursor: String?

        public init(tags: [E2B.TemplateTagGroup], nextCursor: String? = nil) {
            self.tags = tags
            self.nextCursor = nextCursor
        }
    }
}
