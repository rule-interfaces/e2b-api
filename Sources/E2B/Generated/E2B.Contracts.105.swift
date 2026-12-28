public import E2B_Types

extension E2B.Path.Unstable {
    public struct Teams: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable {
    public var teams: E2B.Path.Unstable.Teams { .init(contract: contract) }
}
