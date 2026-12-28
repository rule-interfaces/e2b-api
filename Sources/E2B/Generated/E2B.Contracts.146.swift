public import Coder
public import E2B_Types
public import IETF_RFC_3339
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management.Project {
    public struct Limits: Sendable {
        package let contract: E2BContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management.Project {
    public var limits: E2B.Path.Unstable.Management.Project.Limits { .init(contract: contract, projectId: projectId) }
}

extension E2B.Path.Unstable.Management.Project.Limits {
    public func replace(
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
    ) async throws(E2B.Failure) {
        try await self.contract.unstable.management.projects.limits.replace(
            projectId: self.projectId,
            E2BContracts.API.Unstable.Management.Projects.Limits.Request.Replace(
                revision: revision,
                concurrentSandboxes: concurrentSandboxes,
                maxSandboxLengthHours: maxSandboxLengthHours,
                maxVcpu: maxVcpu,
                maxRamMb: maxRamMb,
                diskMb: diskMb,
                concurrentTemplateBuilds: concurrentTemplateBuilds,
                eventsTtlDays: eventsTtlDays,
                defaultFreeDiskSizeMb: defaultFreeDiskSizeMb,
                apiTeamRpsList: apiTeamRpsList,
                apiTeamRpsDelete: apiTeamRpsDelete,
                maxSecrets: maxSecrets,
                maxFreeDiskSizeMb: maxFreeDiskSizeMb,
                maxDiskSizeMb: maxDiskSizeMb,
                decidedAt: decidedAt
            )
        )
    }
}
