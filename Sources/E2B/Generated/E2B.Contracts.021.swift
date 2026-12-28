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

extension E2BContracts.API.Unstable.Admin.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ban: Ban.Interface, Sendable {
        public protocol Interface {
            func replace(teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure) -> E2B.AdminTeamBanResult
            func delete(teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.Ban: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Teams.Ban.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "unstable/admin/teams"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "ban"
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.Ban.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "unstable/admin/teams"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "ban"
    }
}
