import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxSettings: Hashable, Sendable, JSON.Coded {
        @Named("defaultAllowPublicTraffic")
        public var defaultAllowPublicTraffic: Bool?
        @Named("defaultExposeLocalhostPorts")
        public var defaultExposeLocalhostPorts: Bool?

        public init(defaultAllowPublicTraffic: Bool? = nil, defaultExposeLocalhostPorts: Bool? = nil) {
            self.defaultAllowPublicTraffic = defaultAllowPublicTraffic
            self.defaultExposeLocalhostPorts = defaultExposeLocalhostPorts
        }
    }
}
