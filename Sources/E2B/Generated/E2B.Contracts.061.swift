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

extension E2BContracts.API.Templates.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(templateId: String, buildId: String, _ query: E2BContracts.API.Templates.Builds.Status.Request.GetQuery) async throws(E2B.Failure) -> E2B.TemplateBuildInfo
        }
    }
}

extension E2BContracts.API.Templates.Builds.Status: HTTP.Interface {}

extension E2BContracts.API.Templates.Builds.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        \.templateId
        "builds"
        \.buildId
        "status"
        HTTP.Query.form(E2BContracts.API.Templates.Builds.Status.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Templates.Builds.Status {
    public enum Request {}
}

extension E2BContracts.API.Templates.Builds.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("logsOffset")
        public var logsOffset: Int32?
        public var limit: Int32?
        public var level: E2BContracts.API.Templates.Builds.Status.Request.GetQuery.Level?

        public init(logsOffset: Int32? = nil, limit: Int32? = nil, level: E2BContracts.API.Templates.Builds.Status.Request.GetQuery.Level? = nil) {
            self.logsOffset = logsOffset
            self.limit = limit
            self.level = level
        }
    }
}

extension E2BContracts.API.Templates.Builds.Status.Request.GetQuery.Level {
    public var description: String { rawValue }
}

extension E2BContracts.API.Templates.Builds.Status.Request.GetQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case debug
        case info
        case warn
        case error
    }
}
