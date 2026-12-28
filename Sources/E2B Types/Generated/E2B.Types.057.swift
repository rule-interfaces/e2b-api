import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateTagAssignmentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [E2B.TemplateTagAssignment]
        @Named("nextCursor")
        public var nextCursor: String?

        public init(data: [E2B.TemplateTagAssignment], nextCursor: String? = nil) {
            self.data = data
            self.nextCursor = nextCursor
        }
    }
}
