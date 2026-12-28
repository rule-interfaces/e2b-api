import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTemplateAliasResolution: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var naked: E2B.AdminTemplateAliasResolution.Naked?
        public var namespaced: E2B.AdminTemplateAliasResolution.Namespaced?

        public init(name: String, naked: E2B.AdminTemplateAliasResolution.Naked? = nil, namespaced: E2B.AdminTemplateAliasResolution.Namespaced? = nil) {
            self.name = name
            self.naked = naked
            self.namespaced = namespaced
        }
    }
}

extension E2B.AdminTemplateAliasResolution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Naked: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        public var `public`: Bool
        public var aliases: [E2B.AdminResolvedTemplateAlias]?

        public init(templateId: String, public: Bool, aliases: [E2B.AdminResolvedTemplateAlias]? = nil) {
            self.templateId = templateId
            self.`public` = `public`
            self.aliases = aliases
        }
    }
}

extension E2B.AdminTemplateAliasResolution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Namespaced: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        public var `public`: Bool
        public var aliases: [E2B.AdminResolvedTemplateAlias]?

        public init(templateId: String, public: Bool, aliases: [E2B.AdminResolvedTemplateAlias]? = nil) {
            self.templateId = templateId
            self.`public` = `public`
            self.aliases = aliases
        }
    }
}
