public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Unstable.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var aliases: E2BContracts.API.Unstable.Admin.Templates.Aliases { get }
            var defaults: E2BContracts.API.Unstable.Admin.Templates.Defaults { get }
            var lookup: E2BContracts.API.Unstable.Admin.Templates.Lookup { get }
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Templates: HTTP.Interface {}
