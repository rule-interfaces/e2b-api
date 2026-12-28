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
public import JSON

extension E2BContracts.API.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            func list(sandboxId: String, _ query: E2BContracts.API.Events.Sandboxes.Request.ListSandboxIdQuery) async throws(E2B.Failure) -> [E2B.SandboxEvent]
            func list(_ query: E2BContracts.API.Events.Sandboxes.Request.ListQuery) async throws(E2B.Failure) -> [E2B.SandboxEvent]
        }
    }
}

extension E2BContracts.API.Events.Sandboxes: HTTP.Interface {}

extension E2BContracts.API.Events.Sandboxes.ListSandboxId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events/sandboxes"
        \.sandboxId
        HTTP.Query.form(E2BContracts.API.Events.Sandboxes.Request.ListSandboxIdQuery.self)
    }
}

extension E2BContracts.API.Events.Sandboxes.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events/sandboxes"
        HTTP.Query.form(E2BContracts.API.Events.Sandboxes.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Events.Sandboxes {
    public enum Request {}
}

extension E2BContracts.API.Events.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListSandboxIdQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int32?
        public var limit: Int32?
        @Named("orderAsc")
        public var orderAsc: Bool?
        public var types: [String]?

        public init(offset: Int32? = nil, limit: Int32? = nil, orderAsc: Bool? = nil, types: [String]? = nil) {
            self.offset = offset
            self.limit = limit
            self.orderAsc = orderAsc
            self.types = types
        }
    }
}

extension E2BContracts.API.Events.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int32?
        public var limit: Int32?
        @Named("orderAsc")
        public var orderAsc: Bool?
        public var types: [String]?

        public init(offset: Int32? = nil, limit: Int32? = nil, orderAsc: Bool? = nil, types: [String]? = nil) {
            self.offset = offset
            self.limit = limit
            self.orderAsc = orderAsc
            self.types = types
        }
    }
}
