public import Byte
public import E2B_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Volumecontent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct File: File.Interface, Sendable {
        public protocol Interface {
            func get(volumeId: String, _ query: E2BContracts.API.Volumecontent.File.Request.GetQuery) async throws(E2B.Failure) -> [Byte]
            func replace(volumeId: String, _ query: E2BContracts.API.Volumecontent.File.Request.ReplaceQuery, _ request: [Byte]) async throws(E2B.Failure) -> E2B.VolumeEntryStat
        }
    }
}

extension E2BContracts.API.Volumecontent.File: HTTP.Interface {}

extension E2BContracts.API.Volumecontent.File.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "volumecontent"
        \.volumeId
        "file"
        HTTP.Query.form(E2BContracts.API.Volumecontent.File.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, E2B.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: E2B.Failure.refusal)
    }
}

extension E2BContracts.API.Volumecontent.File.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "volumecontent"
        \.volumeId
        "file"
        HTTP.Query.form(E2BContracts.API.Volumecontent.File.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension E2BContracts.API.Volumecontent.File {
    public enum Request {}
}

extension E2BContracts.API.Volumecontent.File.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension E2BContracts.API.Volumecontent.File.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var path: String
        public var uid: UInt32?
        public var gid: UInt32?
        public var mode: UInt32?
        public var force: Bool?

        public init(path: String, uid: UInt32? = nil, gid: UInt32? = nil, mode: UInt32? = nil, force: Bool? = nil) {
            self.path = path
            self.uid = uid
            self.gid = gid
            self.mode = mode
            self.force = force
        }
    }
}
