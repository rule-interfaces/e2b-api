public import Coder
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

extension E2BContracts.API.Admin.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure) -> [E2B.TeamAPIKey]
            func create(teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: E2BContracts.API.Admin.Teams.ApiKeys.Request.Create) async throws(E2B.Failure) -> E2B.CreatedTeamAPIKey
            func delete(teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, apiKeyId: String) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Admin.Teams.ApiKeys: HTTP.Interface {}

extension E2BContracts.API.Admin.Teams.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/teams"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "api-keys"
    }
}

extension E2BContracts.API.Admin.Teams.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/teams"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "api-keys"
        HTTP.Body.json(E2BContracts.API.Admin.Teams.ApiKeys.Request.Create.self)
    }
}

extension E2BContracts.API.Admin.Teams.ApiKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/teams"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "api-keys"
        \.apiKeyId
    }
}

extension E2BContracts.API.Admin.Teams.ApiKeys {
    public enum Request {}
}

extension E2BContracts.API.Admin.Teams.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
