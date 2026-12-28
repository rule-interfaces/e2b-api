public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTemplateAlias: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("templateID")
        public var templateId: String
        public var alias: String
        @Named("isRenamable")
        public var isRenamable: Bool
        public var namespace: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, templateId: String, alias: String, isRenamable: Bool, namespace: String? = nil) {
            self.id = id
            self.templateId = templateId
            self.alias = alias
            self.isRenamable = isRenamable
            self.namespace = namespace
        }
    }
}
