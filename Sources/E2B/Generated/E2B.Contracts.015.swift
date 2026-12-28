public import Coder
import Coder_Macros
public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restore: Restore.Interface, Sendable {
        public protocol Interface {
            func create(sandboxId: String, _ request: E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore.Request.Create) async throws(E2B.Failure) -> E2B.AdminSandboxBuildRestoreResult
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "unstable/admin/sandboxes"
        \.sandboxId
        "builds/restore"
        HTTP.Body.json(E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore.Request.Create.self)
    }
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore {
    public enum Request {}
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("buildID")
        public var buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.buildId = buildId
        }
    }
}
