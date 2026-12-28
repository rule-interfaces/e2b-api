public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterTeamCount: Hashable, Sendable, JSON.Coded {
        @Named("clusterId")
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("teamCount")
        public var teamCount: Int64

        public init(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, teamCount: Int64) {
            self.clusterId = clusterId
            self.teamCount = teamCount
        }
    }
}
