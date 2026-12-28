import Coder_Macros
public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API.Unstable.Admin.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Defaults: Defaults.Interface, Sendable {
        public protocol Interface {
            func create(_ request: E2BContracts.API.Unstable.Admin.Templates.Defaults.Request.Create) async throws(E2B.Failure) -> E2B.AdminDefaultTemplate
            func update(templateId: String, _ request: E2BContracts.API.Unstable.Admin.Templates.Defaults.Request.Update) async throws(E2B.Failure) -> E2B.AdminDefaultTemplate
            func delete(templateId: String) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Defaults: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Templates.Defaults.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "unstable/admin/templates/defaults"
        HTTP.Body.json(E2BContracts.API.Unstable.Admin.Templates.Defaults.Request.Create.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Defaults.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "unstable/admin/templates/defaults"
        \.templateId
        HTTP.Body.json(E2BContracts.API.Unstable.Admin.Templates.Defaults.Request.Update.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Defaults.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "unstable/admin/templates/defaults"
        \.templateId
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Defaults {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Admin.Templates.Defaults.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        public var description: String?

        public init(templateId: String, description: String? = nil) {
            self.templateId = templateId
            self.description = description
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Defaults.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}
