public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagementProject: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var slug: String
        public var email: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(name: String, slug: String, email: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.name = name
            self.slug = slug
            self.email = email
            self.id = id
            self.clusterId = clusterId
        }
    }
}
