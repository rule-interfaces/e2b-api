import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateTagGroup: Hashable, Sendable, JSON.Coded {
        public var tag: String
        public var assignments: [E2B.TemplateTagAssignment]
        @Named("hasMore")
        public var hasMore: Bool

        public init(tag: String, assignments: [E2B.TemplateTagAssignment], hasMore: Bool) {
            self.tag = tag
            self.assignments = assignments
            self.hasMore = hasMore
        }
    }
}
