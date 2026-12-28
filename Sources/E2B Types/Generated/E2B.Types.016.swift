public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTeamBanResult: Hashable, Sendable, JSON.Coded {
        @Named("teamID")
        public var teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("sandboxesKilled")
        public var sandboxesKilled: Int64
        @Named("sandboxesFailedToKill")
        public var sandboxesFailedToKill: Int64
        @Named("buildsCancelled")
        public var buildsCancelled: Int64
        @Named("buildsFailedToCancel")
        public var buildsFailedToCancel: Int64
        @Named("sandboxKillError")
        public var sandboxKillError: String?
        @Named("buildCancelError")
        public var buildCancelError: String?

        public init(
            teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sandboxesKilled: Int64,
            sandboxesFailedToKill: Int64,
            buildsCancelled: Int64,
            buildsFailedToCancel: Int64,
            sandboxKillError: String? = nil,
            buildCancelError: String? = nil
        ) {
            self.teamId = teamId
            self.sandboxesKilled = sandboxesKilled
            self.sandboxesFailedToKill = sandboxesFailedToKill
            self.buildsCancelled = buildsCancelled
            self.buildsFailedToCancel = buildsFailedToCancel
            self.sandboxKillError = sandboxKillError
            self.buildCancelError = buildCancelError
        }
    }
}
