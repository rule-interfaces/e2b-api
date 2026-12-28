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

extension E2BContracts.API.Volumecontent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dir: Dir.Interface, Sendable {
        public protocol Interface {
            func list(volumeId: String, _ query: E2BContracts.API.Volumecontent.Dir.Request.ListQuery) async throws(E2B.Failure) -> [E2B.VolumeEntryStat]
            func create(volumeId: String, _ query: E2BContracts.API.Volumecontent.Dir.Request.CreateQuery) async throws(E2B.Failure) -> E2B.VolumeEntryStat
        }
    }
}

extension E2BContracts.API.Volumecontent.Dir: HTTP.Interface {}

extension E2BContracts.API.Volumecontent.Dir.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "volumecontent"
        \.volumeId
        "dir"
        HTTP.Query.form(E2BContracts.API.Volumecontent.Dir.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Volumecontent.Dir.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "volumecontent"
        \.volumeId
        "dir"
        HTTP.Query.form(E2BContracts.API.Volumecontent.Dir.Request.CreateQuery.self)
    }
}

extension E2BContracts.API.Volumecontent.Dir {
    public enum Request {}
}

extension E2BContracts.API.Volumecontent.Dir.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var path: String
        public var depth: UInt32?

        public init(path: String, depth: UInt32? = nil) {
            self.path = path
            self.depth = depth
        }
    }
}

extension E2BContracts.API.Volumecontent.Dir.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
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
