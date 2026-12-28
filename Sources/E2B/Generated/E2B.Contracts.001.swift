public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            func get() async throws(E2B.Failure) -> String
        }
    }
}

extension E2BContracts.API.Health: HTTP.Interface {}

extension E2BContracts.API.Health.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "health"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, E2B.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: E2B.Failure.refusal)
    }
}
