public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list() async throws(E2B.Failure) -> [E2B.TeamAPIKey]
            func create(_ request: E2BContracts.API.ApiKeys.Request.Create) async throws(E2B.Failure) -> E2B.CreatedTeamAPIKey
            func update(apiKeyId: String, _ request: E2BContracts.API.ApiKeys.Request.Update) async throws(E2B.Failure)
            func delete(apiKeyId: String) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.ApiKeys: HTTP.Interface {}

extension E2BContracts.API.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api-keys"
    }
}

extension E2BContracts.API.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api-keys"
        HTTP.Body.json(E2BContracts.API.ApiKeys.Request.Create.self)
    }
}

extension E2BContracts.API.ApiKeys.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api-keys"
        \.apiKeyId
        HTTP.Body.json(E2BContracts.API.ApiKeys.Request.Update.self)
    }
}

extension E2BContracts.API.ApiKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api-keys"
        \.apiKeyId
    }
}

extension E2BContracts.API.ApiKeys {
    public enum Request {}
}

extension E2BContracts.API.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension E2BContracts.API.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
