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
import JSON
import JSON_IETF_RFC_9562

extension E2BContracts.API.Unstable.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var query: E2BContracts.API.Unstable.Admin.Teams.Query { get }
            var bans: E2BContracts.API.Unstable.Admin.Teams.Bans { get }
            var schedulingLabels: E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels { get }
            var ban: E2BContracts.API.Unstable.Admin.Teams.Ban { get }
            func get(teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure) -> E2B.AdminTeam
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Teams: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Teams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/admin/teams"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
