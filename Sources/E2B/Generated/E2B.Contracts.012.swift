public import Coder
public import E2B_Types
public import Form
public import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension E2BContracts.API.Unstable.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statuses: Statuses.Interface, Sendable {
        public protocol Interface {
            func get(_ query: E2BContracts.API.Unstable.Builds.Statuses.Request.GetQuery) async throws(E2B.Failure) -> E2B.BuildsStatusesResponse
        }
    }
}

extension E2BContracts.API.Unstable.Builds.Statuses: HTTP.Interface {}

extension E2BContracts.API.Unstable.Builds.Statuses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/builds/statuses"
        HTTP.Query.form(E2BContracts.API.Unstable.Builds.Statuses.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Unstable.Builds.Statuses {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Builds.Statuses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var buildIds: E2B.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>

        public init(buildIds: E2B.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>) {
            self.buildIds = buildIds
        }
    }
}
