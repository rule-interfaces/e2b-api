import Coder_Macros
public import E2B_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var groups: E2BContracts.API.Templates.Tags.Groups { get }
            var count: E2BContracts.API.Templates.Tags.Count { get }
            var exists: E2BContracts.API.Templates.Tags.Exists { get }
            var assignments: E2BContracts.API.Templates.Tags.Assignments { get }
            func create(
                _ headers: E2BContracts.API.Templates.Tags.Request.CreateHeaders,
                _ request: E2BContracts.API.Templates.Tags.Request.Create
            ) async throws(E2B.Failure) -> E2B.AssignedTemplateTags
            func delete(_ request: E2BContracts.API.Templates.Tags.Request.Delete) async throws(E2B.Failure)
            func list(templateId: String) async throws(E2B.Failure) -> [E2B.TemplateTag]
        }
    }
}

extension E2BContracts.API.Templates.Tags: HTTP.Interface {}

extension E2BContracts.API.Templates.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "templates/tags"
        HTTP.Header.record(E2BContracts.API.Templates.Tags.Request.CreateHeaders.self)
        HTTP.Body.json(E2BContracts.API.Templates.Tags.Request.Create.self)
    }
}

extension E2BContracts.API.Templates.Tags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "templates/tags"
        HTTP.Body.json(E2BContracts.API.Templates.Tags.Request.Delete.self)
    }
}

extension E2BContracts.API.Templates.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("templates/aliases/{}")
        "templates"
        \.templateId
        "tags"
    }
}

extension E2BContracts.API.Templates.Tags {
    public enum Request {}
}

extension E2BContracts.API.Templates.Tags.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension E2BContracts.API.Templates.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var target: String
        public var tags: [String]

        public init(target: String, tags: [String]) {
            self.target = target
            self.tags = tags
        }
    }
}

extension E2BContracts.API.Templates.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var tags: [String]

        public init(name: String, tags: [String]) {
            self.name = name
            self.tags = tags
        }
    }
}

extension E2BContracts.API.Templates.Tags.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.Templates.Tags.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
