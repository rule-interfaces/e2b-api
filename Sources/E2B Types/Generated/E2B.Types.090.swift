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
    public struct ClusterTeamListItem: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var email: String
        @Named("isBanned")
        public var isBanned: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String?
        public var slug: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, email: String, isBanned: Bool, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String? = nil, slug: String? = nil) {
            self.id = id
            self.email = email
            self.isBanned = isBanned
            self.createdAt = createdAt
            self.name = name
            self.slug = slug
        }
    }
}
