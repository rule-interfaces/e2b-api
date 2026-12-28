public import Coder
import Coder_Macros
public import E2B_Types
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API.Unstable.Admin.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            var resolve: E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve { get }
            func create(_ request: E2BContracts.API.Unstable.Admin.Templates.Aliases.Request.Create) async throws(E2B.Failure) -> E2B.AdminTemplateAlias
            func delete(aliasId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure) -> E2B.AdminTemplateAliasDeleted
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Aliases: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Templates.Aliases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "unstable/admin/templates/aliases"
        HTTP.Body.json(E2BContracts.API.Unstable.Admin.Templates.Aliases.Request.Create.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Aliases.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "unstable/admin/templates/aliases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Aliases {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Admin.Templates.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        public var alias: String

        public init(templateId: String, alias: String) {
            self.templateId = templateId
            self.alias = alias
        }
    }
}
