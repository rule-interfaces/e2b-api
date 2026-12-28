public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Admin.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            var cancel: E2BContracts.API.Admin.Teams.Builds.Cancel { get }
        }
    }
}

extension E2BContracts.API.Admin.Teams.Builds: HTTP.Interface {}
