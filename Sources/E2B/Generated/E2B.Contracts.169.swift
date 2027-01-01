public import E2B_Types

extension E2B.Path.V3 {
    public struct Templates: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.V3 {
    public var templates: E2B.Path.V3.Templates { .init(contract: contract) }
}

extension E2B.Path.V3.Templates {
    public func create(
        name: String? = nil,
        tags: [String]? = nil,
        alias: String? = nil,
        teamId: String? = nil,
        cpuCount: Int32? = nil,
        maxCpuCount: Int32? = nil,
        memoryMb: Int32? = nil,
        maxMemoryMb: Int32? = nil,
        minFreeDiskMb: Int32? = nil,
        idempotencyKey: String? = nil
    ) async throws(E2B.Failure) -> E2B.TemplateRequestResponseV3 {
        try await self.contract.v3.templates.create(
            E2BContracts.API.V3.Templates.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            E2BContracts.API.V3.Templates.Request.Create(
                name: name,
                tags: tags,
                alias: alias,
                teamId: teamId,
                cpuCount: cpuCount,
                maxCpuCount: maxCpuCount,
                memoryMb: memoryMb,
                maxMemoryMb: maxMemoryMb,
                minFreeDiskMb: minFreeDiskMb
            )
        )
    }
}
