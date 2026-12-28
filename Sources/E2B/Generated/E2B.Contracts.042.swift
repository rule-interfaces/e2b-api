public import Coder
public import E2B_Types
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API.Unstable.Management.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Block: Block.Interface, Sendable {
        public protocol Interface {
            func replace(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: E2BContracts.API.Unstable.Management.Projects.Block.Request.Replace) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Unstable.Management.Projects.Block: HTTP.Interface {}

extension E2BContracts.API.Unstable.Management.Projects.Block.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "unstable/management/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "block"
        HTTP.Body.json(E2BContracts.API.Unstable.Management.Projects.Block.Request.Replace.self)
    }
}

extension E2BContracts.API.Unstable.Management.Projects.Block {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Management.Projects.Block.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var revision: Int64
        public var blocked: Bool
        public var reason: String?
        public var decidedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(revision: Int64, blocked: Bool, reason: String? = nil, decidedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.revision = revision
            self.blocked = blocked
            self.reason = reason
            self.decidedAt = decidedAt
        }
    }
}
