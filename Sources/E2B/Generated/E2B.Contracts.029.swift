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

extension E2BContracts.API.Unstable.Admin.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lookup: Lookup.Interface, Sendable {
        public protocol Interface {
            func get(_ query: E2BContracts.API.Unstable.Admin.Templates.Lookup.Request.GetQuery) async throws(E2B.Failure) -> E2B.AdminTemplateLookup
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Lookup: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Templates.Lookup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/admin/templates/lookup"
        HTTP.Query.form(E2BContracts.API.Unstable.Admin.Templates.Lookup.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Templates.Lookup {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Admin.Templates.Lookup.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String

        public init(query: String) {
            self.query = query
        }
    }
}
