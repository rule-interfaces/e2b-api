import Coder_Macros
public import E2B_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Unstable.Admin.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            var restore: E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore { get }
            func list(sandboxId: String, _ query: E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery) async throws(E2B.Failure) -> E2B.AdminSandboxBuildList
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/admin/sandboxes"
        \.sandboxId
        "builds"
        HTTP.Query.form(E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("statusGroup")
        public var statusGroup: E2B.Joined<E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.StatusGroup>?
        public var tag: String?
        public var order: E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.Order?
        public var limit: Int32?
        public var offset: Int32?

        public init(
            statusGroup: E2B.Joined<E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.StatusGroup>? = nil,
            tag: String? = nil,
            order: E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.Order? = nil,
            limit: Int32? = nil,
            offset: Int32? = nil
        ) {
            self.statusGroup = statusGroup
            self.tag = tag
            self.order = order
            self.limit = limit
            self.offset = offset
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.StatusGroup {
    public var description: String { rawValue }
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery {
    public enum StatusGroup: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case inProgress = "in_progress"
        case ready
        case failed
    }
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
