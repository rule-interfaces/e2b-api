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
    public struct Exists: Exists.Interface, Sendable {
        public protocol Interface {
            func get(templateId: String, _ query: E2BContracts.API.Templates.Tags.Exists.Request.GetQuery) async throws(E2B.Failure) -> E2B.TemplateTagExistsResponse
        }
    }
}

extension E2BContracts.API.Templates.Tags.Exists: HTTP.Interface {}

extension E2BContracts.API.Templates.Tags.Exists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        \.templateId
        "tags/exists"
        HTTP.Query.form(E2BContracts.API.Templates.Tags.Exists.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Templates.Tags.Exists {
    public enum Request {}
}

extension E2BContracts.API.Templates.Tags.Exists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var tag: String

        public init(tag: String) {
            self.tag = tag
        }
    }
}
