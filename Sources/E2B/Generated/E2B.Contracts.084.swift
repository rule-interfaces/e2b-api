public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Volumes: Volumes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(E2B.Failure) -> [E2B.Volume]
            func create(_ request: E2BContracts.API.Volumes.Request.Create) async throws(E2B.Failure) -> E2B.VolumeAndToken
            func get(volumeId: String) async throws(E2B.Failure) -> E2B.VolumeAndToken
            func delete(volumeId: String) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Volumes: HTTP.Interface {}

extension E2BContracts.API.Volumes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "volumes"
    }
}

extension E2BContracts.API.Volumes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "volumes"
        HTTP.Body.json(E2BContracts.API.Volumes.Request.Create.self)
    }
}

extension E2BContracts.API.Volumes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "volumes"
        \.volumeId
    }
}

extension E2BContracts.API.Volumes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "volumes"
        \.volumeId
    }
}

extension E2BContracts.API.Volumes {
    public enum Request {}
}

extension E2BContracts.API.Volumes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
