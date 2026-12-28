import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxNetworkConfig: Hashable, Sendable, JSON.Coded {
        @Named("allowPublicTraffic")
        public var allowPublicTraffic: Bool?
        @Named("exposeLocalhostPorts")
        public var exposeLocalhostPorts: Bool?
        @Named("allowOut")
        public var allowOut: [String]?
        @Named("denyOut")
        public var denyOut: [String]?
        @Named("dnsServers")
        public var dnsServers: [String]?
        @Named("egressProxy")
        public var egressProxy: E2B.SandboxNetworkConfig.EgressProxy?
        @Named("maskRequestHost")
        public var maskRequestHost: String?
        @Named("httpsPorts")
        public var httpsPorts: [UInt32]?
        public var rules: [String: [E2B.SandboxNetworkRule]]?

        public init(
            allowPublicTraffic: Bool? = nil,
            exposeLocalhostPorts: Bool? = nil,
            allowOut: [String]? = nil,
            denyOut: [String]? = nil,
            dnsServers: [String]? = nil,
            egressProxy: E2B.SandboxNetworkConfig.EgressProxy? = nil,
            maskRequestHost: String? = nil,
            httpsPorts: [UInt32]? = nil,
            rules: [String: [E2B.SandboxNetworkRule]]? = nil
        ) {
            self.allowPublicTraffic = allowPublicTraffic
            self.exposeLocalhostPorts = exposeLocalhostPorts
            self.allowOut = allowOut
            self.denyOut = denyOut
            self.dnsServers = dnsServers
            self.egressProxy = egressProxy
            self.maskRequestHost = maskRequestHost
            self.httpsPorts = httpsPorts
            self.rules = rules
        }
    }
}

extension E2B.SandboxNetworkConfig.EgressProxy {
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

extension E2B.SandboxNetworkConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EgressProxy: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var username: String?
        public var password: String?
        public var tls: E2B.SandboxNetworkConfig.EgressProxy.Tls?

        public init(address: String, username: String? = nil, password: String? = nil, tls: E2B.SandboxNetworkConfig.EgressProxy.Tls? = nil) {
            self.address = address
            self.username = username
            self.password = password
            self.tls = tls
        }
    }
}
