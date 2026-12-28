public import Coder
public import E2B_Types
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API.Unstable.Management.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func replace(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: E2BContracts.API.Unstable.Management.Projects.Members.Request.Replace
            ) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Unstable.Management.Projects.Members: HTTP.Interface {}

extension E2BContracts.API.Unstable.Management.Projects.Members.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "unstable/management/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "members"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(E2BContracts.API.Unstable.Management.Projects.Members.Request.Replace.self)
    }
}

extension E2BContracts.API.Unstable.Management.Projects.Members {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Management.Projects.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var revision: Int64
        public var present: Bool
        public var isDefault: Bool?
        public var role: E2BContracts.API.Unstable.Management.Projects.Members.Request.Replace.Role?
        public var identities: [E2B.ManagementProjectMemberIdentity]?

        public init(
            revision: Int64,
            present: Bool,
            isDefault: Bool? = nil,
            role: E2BContracts.API.Unstable.Management.Projects.Members.Request.Replace.Role? = nil,
            identities: [E2B.ManagementProjectMemberIdentity]? = nil
        ) {
            self.revision = revision
            self.present = present
            self.isDefault = isDefault
            self.role = role
            self.identities = identities
        }
    }
}

extension E2BContracts.API.Unstable.Management.Projects.Members.Request.Replace.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "member": .member
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .member: "member"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension E2BContracts.API.Unstable.Management.Projects.Members.Request.Replace {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case member
        case viewer
        case other(String)
    }
}
