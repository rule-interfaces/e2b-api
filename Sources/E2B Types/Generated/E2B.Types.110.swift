public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeSandbox: Hashable, Sendable, JSON.Coded {
        @Named("teamID")
        public var teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("sandboxID")
        public var sandboxId: String
        @Named("executionID")
        public var executionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("networkMode")
        public var networkMode: String
        @Named("volumesAttached")
        public var volumesAttached: Bool
        @Named("lifecycleHoldUntil")
        public var lifecycleHoldUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sandboxId: String,
            executionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            networkMode: String,
            volumesAttached: Bool,
            lifecycleHoldUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.teamId = teamId
            self.sandboxId = sandboxId
            self.executionId = executionId
            self.networkMode = networkMode
            self.volumesAttached = volumesAttached
            self.lifecycleHoldUntil = lifecycleHoldUntil
        }
    }
}
