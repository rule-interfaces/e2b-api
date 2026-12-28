public import E2B_Types

extension E2B.Path.Unstable.Management {
    public struct Projects: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Management {
    public var projects: E2B.Path.Unstable.Management.Projects { .init(contract: contract) }
}
