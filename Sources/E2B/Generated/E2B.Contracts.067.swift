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
    public struct Assignments: Assignments.Interface, Sendable {
        public protocol Interface {
            func list(templateId: String, tag: String, _ query: E2BContracts.API.Templates.Tags.Assignments.Request.ListQuery) async throws(E2B.Failure) -> E2B.TemplateTagAssignmentsResponse
        }
    }
}

extension E2BContracts.API.Templates.Tags.Assignments: HTTP.Interface {}

extension E2BContracts.API.Templates.Tags.Assignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        \.templateId
        "tags"
        \.tag
        "assignments"
        HTTP.Query.form(E2BContracts.API.Templates.Tags.Assignments.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Templates.Tags.Assignments {
    public enum Request {}
}

extension E2BContracts.API.Templates.Tags.Assignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int32?

        public init(cursor: String? = nil, limit: Int32? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}
