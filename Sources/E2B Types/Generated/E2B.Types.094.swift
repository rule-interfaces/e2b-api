public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryTeamName: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("clusterId")
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(name: String, clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.name = name
            self.clusterId = clusterId
        }
    }
}
