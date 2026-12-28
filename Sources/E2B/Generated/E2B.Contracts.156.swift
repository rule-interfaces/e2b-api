public import E2B_Types

extension E2B.Path.Unstable {
    public struct Build: Sendable {
        package let contract: E2BContracts.API
        package let buildId: String
    }
}

extension E2B.Path.Unstable {
    public func build(_ buildId: String) -> E2B.Path.Unstable.Build { .init(contract: contract, buildId: buildId) }
}

extension E2B.Path.Unstable.Build {
    public func get() async throws(E2B.Failure) -> E2B.BuildInfo { try await self.contract.unstable.builds.get(buildId: self.buildId) }
}
