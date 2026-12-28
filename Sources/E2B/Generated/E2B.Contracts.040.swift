public import Coder
public import E2B_Types
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API.Unstable.Management.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            func replace(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: E2BContracts.API.Unstable.Management.Projects.Limits.Request.Replace) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Unstable.Management.Projects.Limits: HTTP.Interface {}

extension E2BContracts.API.Unstable.Management.Projects.Limits.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "unstable/management/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "limits"
        HTTP.Body.json(E2BContracts.API.Unstable.Management.Projects.Limits.Request.Replace.self)
    }
}

extension E2BContracts.API.Unstable.Management.Projects.Limits {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Management.Projects.Limits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var revision: Int64
        public var concurrentSandboxes: Int32
        public var maxSandboxLengthHours: Int32
        public var maxVcpu: Int32
        public var maxRamMb: Int64
        public var diskMb: Int64
        public var concurrentTemplateBuilds: Int32
        public var eventsTtlDays: Int32
        public var defaultFreeDiskSizeMb: Int64
        public var apiTeamRpsList: Int64
        public var apiTeamRpsDelete: Int64
        public var maxSecrets: Int32
        public var maxFreeDiskSizeMb: Int64?
        public var maxDiskSizeMb: Int64?
        public var decidedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            revision: Int64,
            concurrentSandboxes: Int32,
            maxSandboxLengthHours: Int32,
            maxVcpu: Int32,
            maxRamMb: Int64,
            diskMb: Int64,
            concurrentTemplateBuilds: Int32,
            eventsTtlDays: Int32,
            defaultFreeDiskSizeMb: Int64,
            apiTeamRpsList: Int64,
            apiTeamRpsDelete: Int64,
            maxSecrets: Int32,
            maxFreeDiskSizeMb: Int64? = nil,
            maxDiskSizeMb: Int64? = nil,
            decidedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.revision = revision
            self.concurrentSandboxes = concurrentSandboxes
            self.maxSandboxLengthHours = maxSandboxLengthHours
            self.maxVcpu = maxVcpu
            self.maxRamMb = maxRamMb
            self.diskMb = diskMb
            self.concurrentTemplateBuilds = concurrentTemplateBuilds
            self.eventsTtlDays = eventsTtlDays
            self.defaultFreeDiskSizeMb = defaultFreeDiskSizeMb
            self.apiTeamRpsList = apiTeamRpsList
            self.apiTeamRpsDelete = apiTeamRpsDelete
            self.maxSecrets = maxSecrets
            self.maxFreeDiskSizeMb = maxFreeDiskSizeMb
            self.maxDiskSizeMb = maxDiskSizeMb
            self.decidedAt = decidedAt
        }
    }
}
