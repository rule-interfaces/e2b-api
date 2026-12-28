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
    public struct TeamAPIKey: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var mask: E2B.IdentifierMaskingDetails
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdBy")
        public var createdBy: E2B.TeamAPIKey.CreatedBy?
        @Named("lastUsed")
        public var lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            mask: E2B.IdentifierMaskingDetails,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: E2B.TeamAPIKey.CreatedBy? = nil,
            lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.mask = mask
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.lastUsed = lastUsed
        }
    }
}

extension E2B.TeamAPIKey {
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
