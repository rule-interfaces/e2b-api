import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminDefaultTemplate: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        public var description: String?

        public init(templateId: String, description: String? = nil) {
            self.templateId = templateId
            self.description = description
        }
    }
}
