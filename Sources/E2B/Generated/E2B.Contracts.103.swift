public import E2B_Types

extension E2B.Path {
    public struct Teams: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var teams: E2B.Path.Teams { .init(contract: contract) }
}
