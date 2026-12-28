public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryClusterName: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        @Named("clientId")
        public var clientId: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, clientId: String? = nil) {
            self.id = id
            self.name = name
            self.clientId = clientId
        }
    }
}
