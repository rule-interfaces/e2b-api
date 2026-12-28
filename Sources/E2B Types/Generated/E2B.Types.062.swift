public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeSandboxes: Hashable, Sendable, JSON.Coded {
        @Named("nodeID")
        public var nodeId: String
        @Named("observedAt")
        public var observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var items: [E2B.NodeSandbox]

        public init(nodeId: String, observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, items: [E2B.NodeSandbox]) {
            self.nodeId = nodeId
            self.observedAt = observedAt
            self.items = items
        }
    }
}
