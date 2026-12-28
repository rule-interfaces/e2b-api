public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API.Unstable.Admin.Templates.Aliases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resolve: Resolve.Interface, Sendable {
        public protocol Interface {
            func create(_ request: E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve.Request.Create) async throws(E2B.Failure) -> E2B.AdminTemplateAliasResolveResponse
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "unstable/admin/templates/aliases/resolve"
        HTTP.Body.json(E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve.Request.Create.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public var names: [String]

        public init(namespace: String, names: [String]) {
            self.namespace = namespace
            self.names = names
        }
    }
}
