import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLimits: Hashable, Sendable, JSON.Coded {
        @Named("maxLengthHours")
        public var maxLengthHours: Int64
        @Named("concurrentSandboxes")
        public var concurrentSandboxes: Int64
        @Named("concurrentTemplateBuilds")
        public var concurrentTemplateBuilds: Int64
        @Named("maxVcpu")
        public var maxVcpu: Int64
        @Named("maxRamMb")
        public var maxRamMb: Int64
        @Named("diskMb")
        public var diskMb: Int64
        @Named("eventsTtlDays")
        public var eventsTtlDays: Int64
        @Named("defaultFreeDiskSizeMb")
        public var defaultFreeDiskSizeMb: Int64
        @Named("maxFreeDiskSizeMb")
        public var maxFreeDiskSizeMb: Int64
        @Named("apiTeamRpsList")
        public var apiTeamRpsList: Int64
        @Named("apiTeamRpsDelete")
        public var apiTeamRpsDelete: Int64
        @Named("maxSecrets")
        public var maxSecrets: Int64

        public init(
            maxLengthHours: Int64,
            concurrentSandboxes: Int64,
            concurrentTemplateBuilds: Int64,
            maxVcpu: Int64,
            maxRamMb: Int64,
            diskMb: Int64,
            eventsTtlDays: Int64,
            defaultFreeDiskSizeMb: Int64,
            maxFreeDiskSizeMb: Int64,
            apiTeamRpsList: Int64,
            apiTeamRpsDelete: Int64,
            maxSecrets: Int64
        ) {
            self.maxLengthHours = maxLengthHours
            self.concurrentSandboxes = concurrentSandboxes
            self.concurrentTemplateBuilds = concurrentTemplateBuilds
            self.maxVcpu = maxVcpu
            self.maxRamMb = maxRamMb
            self.diskMb = diskMb
            self.eventsTtlDays = eventsTtlDays
            self.defaultFreeDiskSizeMb = defaultFreeDiskSizeMb
            self.maxFreeDiskSizeMb = maxFreeDiskSizeMb
            self.apiTeamRpsList = apiTeamRpsList
            self.apiTeamRpsDelete = apiTeamRpsDelete
            self.maxSecrets = maxSecrets
        }
    }
}
