public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultTemplates: DefaultTemplates.Interface, Sendable {
        public protocol Interface {
            func list() async throws(E2B.Failure) -> [E2B.Template]
        }
    }
}

extension E2BContracts.API.DefaultTemplates: HTTP.Interface {}

extension E2BContracts.API.DefaultTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "default-templates"
    }
}
