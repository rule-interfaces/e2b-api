public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookDetail: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("teamId")
        public var teamId: String
        public var name: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var enabled: Bool
        public var events: [String]

        public init(id: String, teamId: String, name: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, enabled: Bool, events: [String]) {
            self.id = id
            self.teamId = teamId
            self.name = name
            self.createdAt = createdAt
            self.url = url
            self.enabled = enabled
            self.events = events
        }
    }
}
