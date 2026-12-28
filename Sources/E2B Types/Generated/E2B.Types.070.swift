import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Volume: Hashable, Sendable, JSON.Coded {
        @Named("volumeID")
        public var volumeId: String
        public var name: String

        public init(volumeId: String, name: String) {
            self.volumeId = volumeId
            self.name = name
        }
    }
}
