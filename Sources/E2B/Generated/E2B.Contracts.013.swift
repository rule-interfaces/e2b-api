public import E2B_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            var statuses: E2BContracts.API.Unstable.Builds.Statuses { get }
            func list(_ query: E2BContracts.API.Unstable.Builds.Request.ListQuery) async throws(E2B.Failure) -> E2B.BuildsListResponse
            func get(buildId: String) async throws(E2B.Failure) -> E2B.BuildInfo
        }
    }
}

extension E2BContracts.API.Unstable.Builds: HTTP.Interface {}

extension E2BContracts.API.Unstable.Builds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/builds"
        HTTP.Query.form(E2BContracts.API.Unstable.Builds.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Unstable.Builds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("unstable/builds/statuses")
        "unstable/builds"
        \.buildId
    }
}

extension E2BContracts.API.Unstable.Builds {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Builds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var buildIdOrTemplate: String?
        public var statuses: E2B.Joined<E2BContracts.API.Unstable.Builds.Request.ListQuery.Statuses>?
        public var limit: Int32?
        public var cursor: String?

        public init(buildIdOrTemplate: String? = nil, statuses: E2B.Joined<E2BContracts.API.Unstable.Builds.Request.ListQuery.Statuses>? = nil, limit: Int32? = nil, cursor: String? = nil) {
            self.buildIdOrTemplate = buildIdOrTemplate
            self.statuses = statuses
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension E2BContracts.API.Unstable.Builds.Request.ListQuery.Statuses {
    public var description: String { rawValue }
}

extension E2BContracts.API.Unstable.Builds.Request.ListQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case building
        case failed
        case success
    }
}
