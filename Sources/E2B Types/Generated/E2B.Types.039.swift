import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sandbox: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        @Named("sandboxID")
        public var sandboxId: String
        @Named("clientID")
        public var clientId: String
        @Named("envdVersion")
        public var envdVersion: String
        public var alias: String?
        @Named("envdAccessToken")
        public var envdAccessToken: String?
        @Named("trafficAccessToken")
        public var trafficAccessToken: String?
        public var domain: String?
        @Named("cpuCount")
        public var cpuCount: Int32?
        @Named("memoryMB")
        public var memoryMb: Int32?

        public init(
            templateId: String,
            sandboxId: String,
            clientId: String,
            envdVersion: String,
            alias: String? = nil,
            envdAccessToken: String? = nil,
            trafficAccessToken: String? = nil,
            domain: String? = nil,
            cpuCount: Int32? = nil,
            memoryMb: Int32? = nil
        ) {
            self.templateId = templateId
            self.sandboxId = sandboxId
            self.clientId = clientId
            self.envdVersion = envdVersion
            self.alias = alias
            self.envdAccessToken = envdAccessToken
            self.trafficAccessToken = trafficAccessToken
            self.domain = domain
            self.cpuCount = cpuCount
            self.memoryMb = memoryMb
        }
    }
}
