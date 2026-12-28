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
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(templateId: String, buildId: String, _ query: E2BContracts.API.Templates.Builds.Logs.Request.GetQuery) async throws(E2B.Failure) -> E2B.TemplateBuildLogsResponse
        }
    }
}

extension E2BContracts.API.Templates.Builds.Logs: HTTP.Interface {}

extension E2BContracts.API.Templates.Builds.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        \.templateId
        "builds"
        \.buildId
        "logs"
        HTTP.Query.form(E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Templates.Builds.Logs {
    public enum Request {}
}

extension E2BContracts.API.Templates.Builds.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cursor: Int64?
        public var limit: Int32?
        public var direction: E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Direction?
        public var level: E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Level?
        public var source: E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Source?

        public init(
            cursor: Int64? = nil,
            limit: Int32? = nil,
            direction: E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Direction? = nil,
            level: E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Level? = nil,
            source: E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Source? = nil
        ) {
            self.cursor = cursor
            self.limit = limit
            self.direction = direction
            self.level = level
            self.source = source
        }
    }
}

extension E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Level {
    public var description: String { rawValue }
}

extension E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Source {
    public var description: String { rawValue }
}

extension E2BContracts.API.Templates.Builds.Logs.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case forward
        case backward
    }
}

extension E2BContracts.API.Templates.Builds.Logs.Request.GetQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case debug
        case info
        case warn
        case error
    }
}

extension E2BContracts.API.Templates.Builds.Logs.Request.GetQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case temporary
        case persistent
    }
}
