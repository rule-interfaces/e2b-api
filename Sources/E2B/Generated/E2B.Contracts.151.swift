public import E2B_Types

extension E2B.Path.Unstable {
    public struct Team: Sendable {
        package let contract: E2BContracts.API
        package let teamId: String
    }
}

extension E2B.Path.Unstable {
    public func team(_ teamId: String) -> E2B.Path.Unstable.Team { .init(contract: contract, teamId: teamId) }
}
