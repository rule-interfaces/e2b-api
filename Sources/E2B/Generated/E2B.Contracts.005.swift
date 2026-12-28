public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Unstable.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(teamId: String) async throws(E2B.Failure) -> E2B.TeamStatusResponse
        }
    }
}

extension E2BContracts.API.Unstable.Teams.Status: HTTP.Interface {}

extension E2BContracts.API.Unstable.Teams.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/teams"
        \.teamId
        "status"
    }
}
