import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateTagExistsResponse: Hashable, Sendable, JSON.Coded {
        public var exists: Bool
        @Named("normalizedTag")
        public var normalizedTag: String

        public init(exists: Bool, normalizedTag: String) {
            self.exists = exists
            self.normalizedTag = normalizedTag
        }
    }
}
