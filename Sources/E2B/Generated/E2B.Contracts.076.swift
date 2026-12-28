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

extension E2BContracts.API.Admin.Teams.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func create(teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure) -> E2B.AdminBuildCancelResult
        }
    }
}

extension E2BContracts.API.Admin.Teams.Builds.Cancel: HTTP.Interface {}

extension E2BContracts.API.Admin.Teams.Builds.Cancel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/teams"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "builds/cancel"
    }
}
