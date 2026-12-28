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

extension E2BContracts.API.Unstable.Admin.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SchedulingLabels: SchedulingLabels.Interface, Sendable {
        public protocol Interface {
            func replace(
                teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels.Request.Replace
            ) async throws(E2B.Failure) -> E2B.AdminTeamSchedulingLabels
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "unstable/admin/teams"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "scheduling-labels"
        HTTP.Body.json(E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels.Request.Replace.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var labels: [String]

        public init(labels: [String]) {
            self.labels = labels
        }
    }
}
