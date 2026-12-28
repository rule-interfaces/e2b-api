import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rig: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var provider: String
        @Named("resourceID")
        public var resourceId: String
        @Named("capacityDesired")
        public var capacityDesired: Int32
        @Named("capacityCurrent")
        public var capacityCurrent: Int32
        @Named("capacityMin")
        public var capacityMin: Int32?
        @Named("capacityMax")
        public var capacityMax: Int32?

        public init(id: String, provider: String, resourceId: String, capacityDesired: Int32, capacityCurrent: Int32, capacityMin: Int32? = nil, capacityMax: Int32? = nil) {
            self.id = id
            self.provider = provider
            self.resourceId = resourceId
            self.capacityDesired = capacityDesired
            self.capacityCurrent = capacityCurrent
            self.capacityMin = capacityMin
            self.capacityMax = capacityMax
        }
    }
}
