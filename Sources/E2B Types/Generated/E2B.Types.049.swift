import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateRequestResponseV3: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        @Named("buildID")
        public var buildId: String
        public var `public`: Bool
        public var names: [String]
        public var tags: [String]
        public var aliases: [String]

        public init(templateId: String, buildId: String, public: Bool, names: [String], tags: [String], aliases: [String]) {
            self.templateId = templateId
            self.buildId = buildId
            self.`public` = `public`
            self.names = names
            self.tags = tags
            self.aliases = aliases
        }
    }
}
