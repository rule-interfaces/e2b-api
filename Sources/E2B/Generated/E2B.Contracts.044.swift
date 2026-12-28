public import Coder
public import E2B_Types
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API.Unstable.Management {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var members: E2BContracts.API.Unstable.Management.Projects.Members { get }
            var limits: E2BContracts.API.Unstable.Management.Projects.Limits { get }
            var settings: E2BContracts.API.Unstable.Management.Projects.Settings { get }
            var block: E2BContracts.API.Unstable.Management.Projects.Block { get }
            var ban: E2BContracts.API.Unstable.Management.Projects.Ban { get }
            func replace(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: E2BContracts.API.Unstable.Management.Projects.Request.Replace
            ) async throws(E2B.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, E2B.ManagementProject>
            func delete(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Unstable.Management.Projects: HTTP.Interface {}

extension E2BContracts.API.Unstable.Management.Projects.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "unstable/management/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(E2BContracts.API.Unstable.Management.Projects.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<E2B.ManagementProject.Codec>>, E2B.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(E2B.ManagementProject.coder)), or: E2B.Failure.refusal)
    }
}

extension E2BContracts.API.Unstable.Management.Projects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "unstable/management/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension E2BContracts.API.Unstable.Management.Projects {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Management.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var slug: String
        public var email: String
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(name: String, slug: String, email: String, clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.name = name
            self.slug = slug
            self.email = email
            self.clusterId = clusterId
        }
    }
}
