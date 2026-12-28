public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTeamBanFailure: Hashable, Sendable, JSON.Coded {
        @Named("teamID")
        public var teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var error: String

        public init(teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, error: String) {
            self.teamId = teamId
            self.error = error
        }
    }
}
