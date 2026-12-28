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

extension E2BContracts.API.Templates.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(templateId: String, _ query: E2BContracts.API.Templates.Tags.Groups.Request.ListQuery) async throws(E2B.Failure) -> E2B.TemplateTagGroupsResponse
        }
    }
}

extension E2BContracts.API.Templates.Tags.Groups: HTTP.Interface {}

extension E2BContracts.API.Templates.Tags.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        \.templateId
        "tags/groups"
        HTTP.Query.form(E2BContracts.API.Templates.Tags.Groups.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Templates.Tags.Groups {
    public enum Request {}
}

extension E2BContracts.API.Templates.Tags.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("assignmentLimit")
        public var assignmentLimit: Int32?
        @Named("tagsLimit")
        public var tagsLimit: Int32?
        @Named("tagsCursor")
        public var tagsCursor: String?
        public var search: String?
        public var sort: E2BContracts.API.Templates.Tags.Groups.Request.ListQuery.Sort?

        public init(
            assignmentLimit: Int32? = nil,
            tagsLimit: Int32? = nil,
            tagsCursor: String? = nil,
            search: String? = nil,
            sort: E2BContracts.API.Templates.Tags.Groups.Request.ListQuery.Sort? = nil
        ) {
            self.assignmentLimit = assignmentLimit
            self.tagsLimit = tagsLimit
            self.tagsCursor = tagsCursor
            self.search = search
            self.sort = sort
        }
    }
}

extension E2BContracts.API.Templates.Tags.Groups.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension E2BContracts.API.Templates.Tags.Groups.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case latestDesc = "latest_desc"
        case latestAsc = "latest_asc"
        case nameAsc = "name_asc"
        case nameDesc = "name_desc"
    }
}
