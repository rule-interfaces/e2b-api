public import Coder
import Coder_Macros
public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API.Unstable.Admin.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bans: Bans.Interface, Sendable {
        public protocol Interface {
            func create(_ request: E2BContracts.API.Unstable.Admin.Teams.Bans.Request.Create) async throws(E2B.Failure) -> E2B.AdminTeamsBanResult
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.Bans: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Teams.Bans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "unstable/admin/teams/bans"
        HTTP.Body.json(E2BContracts.API.Unstable.Admin.Teams.Bans.Request.Create.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.Bans {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Admin.Teams.Bans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("teamIDs")
        public var teamIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(teamIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.teamIds = teamIds
        }
    }
}
