public import E2B_Types

extension E2B.Path.Unstable.Admin {
    public struct Teams: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin {
    public var teams: E2B.Path.Unstable.Admin.Teams { .init(contract: contract) }
}
