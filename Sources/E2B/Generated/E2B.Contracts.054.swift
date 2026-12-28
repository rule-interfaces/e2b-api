import Coder_Macros
public import E2B_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API.V2.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            func start(
                templateId: String,
                buildId: String,
                _ headers: E2BContracts.API.V2.Templates.Builds.Request.StartHeaders,
                _ request: E2BContracts.API.V2.Templates.Builds.Request.Start
            ) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.V2.Templates.Builds: HTTP.Interface {}

extension E2BContracts.API.V2.Templates.Builds.Start: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/templates"
        \.templateId
        "builds"
        \.buildId
        HTTP.Header.record(E2BContracts.API.V2.Templates.Builds.Request.StartHeaders.self)
        HTTP.Body.json(E2BContracts.API.V2.Templates.Builds.Request.Start.self)
    }
}

extension E2BContracts.API.V2.Templates.Builds {
    public enum Request {}
}

extension E2BContracts.API.V2.Templates.Builds.Request {
    public struct StartHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension E2BContracts.API.V2.Templates.Builds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        @Named("fromImage")
        public var fromImage: String?
        @Named("fromTemplate")
        public var fromTemplate: String?
        @Named("fromImageRegistry")
        public var fromImageRegistry: E2B.FromImageRegistry?
        public var force: Bool?
        public var steps: [E2B.TemplateStep]?
        @Named("startCmd")
        public var startCmd: String?
        @Named("readyCmd")
        public var readyCmd: String?

        public init(
            fromImage: String? = nil,
            fromTemplate: String? = nil,
            fromImageRegistry: E2B.FromImageRegistry? = nil,
            force: Bool? = nil,
            steps: [E2B.TemplateStep]? = nil,
            startCmd: String? = nil,
            readyCmd: String? = nil
        ) {
            self.fromImage = fromImage
            self.fromTemplate = fromTemplate
            self.fromImageRegistry = fromImageRegistry
            self.force = force
            self.steps = steps
            self.startCmd = startCmd
            self.readyCmd = readyCmd
        }
    }
}

extension E2BContracts.API.V2.Templates.Builds.Request.StartHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.V2.Templates.Builds.Request.StartHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
