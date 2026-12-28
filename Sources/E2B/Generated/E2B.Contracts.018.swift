public import Coder
import Coder_Macros
public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API.Unstable.Admin.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func create(_ request: E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create) async throws(E2B.Failure) -> E2B.AdminTeamList
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.Query: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Teams.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "unstable/admin/teams/query"
        HTTP.Body.json(E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.Query {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Admin.Teams.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var search: String?
        @Named("hideBanned")
        public var hideBanned: Bool?
        @Named("hideBlocked")
        public var hideBlocked: Bool?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sortBy")
        public var sortBy: E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.SortBy?
        @Named("sortOrder")
        public var sortOrder: E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.SortOrder?
        public var limit: Int32?
        public var offset: Int32?

        public init(
            projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            search: String? = nil,
            hideBanned: Bool? = nil,
            hideBlocked: Bool? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortBy: E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.SortBy? = nil,
            sortOrder: E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.SortOrder? = nil,
            limit: Int32? = nil,
            offset: Int32? = nil
        ) {
            self.projectIds = projectIds
            self.search = search
            self.hideBanned = hideBanned
            self.hideBlocked = hideBlocked
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.limit = limit
            self.offset = offset
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.SortBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "name": .name
            case "email": .email
            case "createdAt": .createdAt
            case "runningSandboxes": .runningSandboxes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .name: "name"
        case .email: "email"
        case .createdAt: "createdAt"
        case .runningSandboxes: "runningSandboxes"
        case .other(let value): value
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.SortOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create {
    public enum SortBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case email
        case createdAt
        case runningSandboxes
        case other(String)
    }
}

extension E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
