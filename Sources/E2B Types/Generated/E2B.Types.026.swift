public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagementClusterProjects: Hashable, Sendable, JSON.Coded {
        public var projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.projectIds = projectIds
        }
    }
}
