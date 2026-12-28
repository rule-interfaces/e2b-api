public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTeamsBanResult: Hashable, Sendable, JSON.Coded {
        public var banned: [E2B.AdminTeamBanResult]
        @Named("notFound")
        public var notFound: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var failed: [E2B.AdminTeamBanFailure]

        public init(banned: [E2B.AdminTeamBanResult], notFound: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], failed: [E2B.AdminTeamBanFailure]) {
            self.banned = banned
            self.notFound = notFound
            self.failed = failed
        }
    }
}
