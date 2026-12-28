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
    public struct AdminTeamListItem: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var email: String
        public var name: String
        @Named("isBanned")
        public var isBanned: Bool
        @Named("isBlocked")
        public var isBlocked: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("memberCount")
        public var memberCount: Int64
        @Named("runningSandboxCount")
        public var runningSandboxCount: Int64?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            email: String,
            name: String,
            isBanned: Bool,
            isBlocked: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            memberCount: Int64,
            runningSandboxCount: Int64? = nil
        ) {
            self.id = id
            self.email = email
            self.name = name
            self.isBanned = isBanned
            self.isBlocked = isBlocked
            self.createdAt = createdAt
            self.memberCount = memberCount
            self.runningSandboxCount = runningSandboxCount
        }
    }
}
