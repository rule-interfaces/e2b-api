public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Unstable.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            func get(teamId: String) async throws(E2B.Failure) -> E2B.TeamLimitsResponse
        }
    }
}

extension E2BContracts.API.Unstable.Teams.Limits: HTTP.Interface {}

extension E2BContracts.API.Unstable.Teams.Limits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/teams"
        \.teamId
        "limits"
    }
}
