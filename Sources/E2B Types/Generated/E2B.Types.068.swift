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
    public struct CreatedTeamAPIKey: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var key: String
        public var mask: E2B.IdentifierMaskingDetails
        public var name: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdBy")
        public var createdBy: E2B.CreatedTeamAPIKey.CreatedBy?
        @Named("lastUsed")
        public var lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            key: String,
            mask: E2B.IdentifierMaskingDetails,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: E2B.CreatedTeamAPIKey.CreatedBy? = nil,
            lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.key = key
            self.mask = mask
            self.name = name
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.lastUsed = lastUsed
        }
    }
}

extension E2B.CreatedTeamAPIKey {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var email: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, email: String? = nil) {
            self.id = id
            self.email = email
        }
    }
}
