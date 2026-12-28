public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func get(alias: String) async throws(E2B.Failure) -> E2B.TemplateAliasResponse
        }
    }
}

extension E2BContracts.API.Templates.Aliases: HTTP.Interface {}

extension E2BContracts.API.Templates.Aliases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates/aliases"
        \.alias
    }
}
