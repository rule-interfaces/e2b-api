public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management.Project {
    public struct Members: Sendable {
        package let contract: E2BContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management.Project {
    public var members: E2B.Path.Unstable.Management.Project.Members { .init(contract: contract, projectId: projectId) }
}
