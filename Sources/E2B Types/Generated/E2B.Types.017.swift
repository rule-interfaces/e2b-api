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
    public struct AdminTeam: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var email: String
        public var name: String
        public var slug: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("isBlocked")
        public var isBlocked: Bool
        @Named("isBanned")
        public var isBanned: Bool
        @Named("sandboxSchedulingLabels")
        public var sandboxSchedulingLabels: [String]
        @Named("blockedReason")
        public var blockedReason: String?
        @Named("clusterId")
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("clusterName")
        public var clusterName: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            email: String,
            name: String,
            slug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isBlocked: Bool,
            isBanned: Bool,
            sandboxSchedulingLabels: [String],
            blockedReason: String? = nil,
            clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            clusterName: String? = nil
        ) {
            self.id = id
            self.email = email
            self.name = name
            self.slug = slug
            self.createdAt = createdAt
            self.isBlocked = isBlocked
            self.isBanned = isBanned
            self.sandboxSchedulingLabels = sandboxSchedulingLabels
            self.blockedReason = blockedReason
            self.clusterId = clusterId
            self.clusterName = clusterName
        }
    }
}
