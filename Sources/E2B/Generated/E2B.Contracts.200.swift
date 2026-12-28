public import E2B_Types

extension E2B.Path {
    public struct Team: Sendable {
        package let contract: E2BContracts.API
        package let teamId: String
    }
}

extension E2B.Path {
    public func team(_ teamId: String) -> E2B.Path.Team { .init(contract: contract, teamId: teamId) }
}
