import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VolumeAndToken: Hashable, Sendable, JSON.Coded {
        @Named("volumeID")
        public var volumeId: String
        public var name: String
        public var token: String
        public var domain: String?

        public init(volumeId: String, name: String, token: String, domain: String? = nil) {
            self.volumeId = volumeId
            self.name = name
            self.token = token
            self.domain = domain
        }
    }
}
