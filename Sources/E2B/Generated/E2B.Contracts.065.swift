public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Templates.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(templateId: String) async throws(E2B.Failure) -> E2B.TemplateTagsCountResponse
        }
    }
}

extension E2BContracts.API.Templates.Tags.Count: HTTP.Interface {}

extension E2BContracts.API.Templates.Tags.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        \.templateId
        "tags/count"
    }
}
