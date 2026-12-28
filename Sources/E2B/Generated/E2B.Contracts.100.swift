public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var health: E2BContracts.API.Health { get }
            var teams: E2BContracts.API.Teams { get }
            var unstable: E2BContracts.API.Unstable { get }
            var sandboxes: E2BContracts.API.Sandboxes { get }
            var v2: E2BContracts.API.V2 { get }
            var snapshots: E2BContracts.API.Snapshots { get }
            var v3: E2BContracts.API.V3 { get }
            var templates: E2BContracts.API.Templates { get }
            var defaultTemplates: E2BContracts.API.DefaultTemplates { get }
            var nodes: E2BContracts.API.Nodes { get }
            var admin: E2BContracts.API.Admin { get }
            var apiKeys: E2BContracts.API.ApiKeys { get }
            var volumes: E2BContracts.API.Volumes { get }
            var secrets: E2BContracts.API.Secrets { get }
            var clusters: E2BContracts.API.Clusters { get }
            var events: E2BContracts.API.Events { get }
            var volumecontent: E2BContracts.API.Volumecontent { get }
        }
    }
}

extension E2BContracts.API: HTTP.Interface {}
