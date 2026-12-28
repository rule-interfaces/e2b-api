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
public import JSON_Macros

extension E2BContracts.API.Volumecontent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Path: Path.Interface, Sendable {
        public protocol Interface {
            func get(volumeId: String, _ query: E2BContracts.API.Volumecontent.Path.Request.GetQuery) async throws(E2B.Failure) -> E2B.VolumeEntryStat
            func update(
                volumeId: String,
                _ query: E2BContracts.API.Volumecontent.Path.Request.UpdateQuery,
                _ request: E2BContracts.API.Volumecontent.Path.Request.Update
            ) async throws(E2B.Failure) -> E2B.VolumeEntryStat
            func delete(volumeId: String, _ query: E2BContracts.API.Volumecontent.Path.Request.DeleteQuery) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Volumecontent.Path: HTTP.Interface {}

extension E2BContracts.API.Volumecontent.Path.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "volumecontent"
        \.volumeId
        "path"
        HTTP.Query.form(E2BContracts.API.Volumecontent.Path.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Volumecontent.Path.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "volumecontent"
        \.volumeId
        "path"
        HTTP.Query.form(E2BContracts.API.Volumecontent.Path.Request.UpdateQuery.self)
        HTTP.Body.json(E2BContracts.API.Volumecontent.Path.Request.Update.self)
    }
}

extension E2BContracts.API.Volumecontent.Path.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "volumecontent"
        \.volumeId
        "path"
        HTTP.Query.form(E2BContracts.API.Volumecontent.Path.Request.DeleteQuery.self)
    }
}

extension E2BContracts.API.Volumecontent.Path {
    public enum Request {}
}

extension E2BContracts.API.Volumecontent.Path.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension E2BContracts.API.Volumecontent.Path.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension E2BContracts.API.Volumecontent.Path.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var uid: UInt32?
        public var gid: UInt32?
        public var mode: UInt32?

        public init(uid: UInt32? = nil, gid: UInt32? = nil, mode: UInt32? = nil) {
            self.uid = uid
            self.gid = gid
            self.mode = mode
        }
    }
}

extension E2BContracts.API.Volumecontent.Path.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}
