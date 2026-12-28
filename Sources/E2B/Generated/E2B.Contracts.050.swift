import Coder_Macros
public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Network: Network.Interface, Sendable {
        public protocol Interface {
            func replace(sandboxId: String, _ request: E2BContracts.API.Sandboxes.Network.Request.Replace) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Sandboxes.Network: HTTP.Interface {}

extension E2BContracts.API.Sandboxes.Network.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "sandboxes"
        \.sandboxId
        "network"
        HTTP.Body.json(E2BContracts.API.Sandboxes.Network.Request.Replace.self)
    }
}

extension E2BContracts.API.Sandboxes.Network {
    public enum Request {}
}

extension E2BContracts.API.Sandboxes.Network.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("allowOut")
        public var allowOut: [String]?
        @Named("denyOut")
        public var denyOut: [String]?
        @Named("dnsServers")
        public var dnsServers: [String]?
        @Named("egressProxy")
        public var egressProxy: E2BContracts.API.Sandboxes.Network.Request.Replace.EgressProxy?
        public var rules: [String: [E2B.SandboxNetworkRule]]?
        public var allowInternetAccess: Bool?

        public init(
            allowOut: [String]? = nil,
            denyOut: [String]? = nil,
            dnsServers: [String]? = nil,
            egressProxy: E2BContracts.API.Sandboxes.Network.Request.Replace.EgressProxy? = nil,
            rules: [String: [E2B.SandboxNetworkRule]]? = nil,
            allowInternetAccess: Bool? = nil
        ) {
            self.allowOut = allowOut
            self.denyOut = denyOut
            self.dnsServers = dnsServers
            self.egressProxy = egressProxy
            self.rules = rules
            self.allowInternetAccess = allowInternetAccess
        }
    }
}

extension E2BContracts.API.Sandboxes.Network.Request.Replace.EgressProxy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tls: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("serverName")
        public var serverName: String?
        @Named("caCert")
        public var caCert: String?

        public init(enabled: Bool, serverName: String? = nil, caCert: String? = nil) {
            self.enabled = enabled
            self.serverName = serverName
            self.caCert = caCert
        }
    }
}

extension E2BContracts.API.Sandboxes.Network.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EgressProxy: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var username: String?
        public var password: String?
        public var tls: E2BContracts.API.Sandboxes.Network.Request.Replace.EgressProxy.Tls?

        public init(address: String, username: String? = nil, password: String? = nil, tls: E2BContracts.API.Sandboxes.Network.Request.Replace.EgressProxy.Tls? = nil) {
            self.address = address
            self.username = username
            self.password = password
            self.tls = tls
        }
    }
}
