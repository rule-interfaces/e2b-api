public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTemplateAliasDeleted: Hashable, Sendable, JSON.Coded {
        @Named("aliasID")
        public var aliasId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("templateID")
        public var templateId: String
        public var alias: String

        public init(aliasId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, templateId: String, alias: String) {
            self.aliasId = aliasId
            self.templateId = templateId
            self.alias = alias
        }
    }
}
