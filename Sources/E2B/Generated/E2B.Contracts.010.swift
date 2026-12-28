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

extension E2BContracts.API.Unstable.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: E2BContracts.API.Unstable.Templates.Search.Request.ListQuery) async throws(E2B.Failure) -> E2B.TemplateSearchResponse
        }
    }
}

extension E2BContracts.API.Unstable.Templates.Search: HTTP.Interface {}

extension E2BContracts.API.Unstable.Templates.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/templates/search"
        HTTP.Query.form(E2BContracts.API.Unstable.Templates.Search.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Unstable.Templates.Search {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Templates.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var sort: E2BContracts.API.Unstable.Templates.Search.Request.ListQuery.Sort?
        public var `public`: Bool?
        public var limit: Int32?
        public var cursor: String?

        public init(search: String? = nil, sort: E2BContracts.API.Unstable.Templates.Search.Request.ListQuery.Sort? = nil, public: Bool? = nil, limit: Int32? = nil, cursor: String? = nil) {
            self.search = search
            self.sort = sort
            self.`public` = `public`
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension E2BContracts.API.Unstable.Templates.Search.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension E2BContracts.API.Unstable.Templates.Search.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAtDesc = "created_at_desc"
        case createdAtAsc = "created_at_asc"
        case updatedAtDesc = "updated_at_desc"
        case updatedAtAsc = "updated_at_asc"
    }
}
