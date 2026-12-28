public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Admin {
    public struct Team: Sendable {
        package let contract: E2BContracts.API
        package let teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Admin {
    public func team(_ teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> E2B.Path.Admin.Team { .init(contract: contract, teamId: teamId) }
}
