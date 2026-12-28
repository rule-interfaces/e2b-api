import Coder_Macros
public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PausedRetention: PausedRetention.Interface, Sendable {
        public protocol Interface {
            func replace(sandboxId: String, _ request: E2BContracts.API.Sandboxes.PausedRetention.Request.Replace) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Sandboxes.PausedRetention: HTTP.Interface {}

extension E2BContracts.API.Sandboxes.PausedRetention.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "sandboxes"
        \.sandboxId
        "paused-retention"
        HTTP.Body.json(E2BContracts.API.Sandboxes.PausedRetention.Request.Replace.self)
    }
}

extension E2BContracts.API.Sandboxes.PausedRetention {
    public enum Request {}
}

extension E2BContracts.API.Sandboxes.PausedRetention.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("pausedRetentionSeconds")
        public var pausedRetentionSeconds: Int64?

        public init(pausedRetentionSeconds: Int64? = nil) {
            self.pausedRetentionSeconds = pausedRetentionSeconds
        }
    }
}
