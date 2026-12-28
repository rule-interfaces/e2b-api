import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MachineInfo: Hashable, Sendable, JSON.Coded {
        @Named("cpuFamily")
        public var cpuFamily: String
        @Named("cpuModel")
        public var cpuModel: String
        @Named("cpuModelName")
        public var cpuModelName: String
        @Named("cpuArchitecture")
        public var cpuArchitecture: String

        public init(cpuFamily: String, cpuModel: String, cpuModelName: String, cpuArchitecture: String) {
            self.cpuFamily = cpuFamily
            self.cpuModel = cpuModel
            self.cpuModelName = cpuModelName
            self.cpuArchitecture = cpuArchitecture
        }
    }
}
