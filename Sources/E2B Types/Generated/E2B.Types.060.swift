import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateAliasResponse: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        public var `public`: Bool

        public init(templateId: String, public: Bool) {
            self.templateId = templateId
            self.`public` = `public`
        }
    }
}
