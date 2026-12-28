public import Coder
import Coder_Macros
public import E2B_Types
public import Form
import Form_IETF_RFC_4122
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

extension E2BContracts.API.Unstable.Admin.Clusters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            func list(
                clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery
            ) async throws(E2B.Failure) -> E2B.ClusterTeamListResponse
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Clusters.Teams: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Clusters.Teams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/admin/clusters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "teams"
        HTTP.Query.form(E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Clusters.Teams {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Admin.Clusters.Teams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: Int32?
        @Named("sortBy")
        public var sortBy: E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.SortOrder?

        public init(
            limit: Int32? = nil,
            offset: Int32? = nil,
            sortBy: E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.SortBy? = nil,
            sortOrder: E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.SortOrder? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt
        case name
    }
}

extension E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
