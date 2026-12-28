public import Coder
public import E2B_Types
public import IETF_RFC_3986

extension E2B.Path.Events {
    public struct Webhooks: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Events {
    public var webhooks: E2B.Path.Events.Webhooks { .init(contract: contract) }
}

extension E2B.Path.Events.Webhooks {
    public func list() async throws(E2B.Failure) -> [E2B.WebhookDetail] { try await self.contract.events.webhooks.list() }

    public func create(name: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, events: [String], signatureSecret: String, enabled: Bool? = nil) async throws(E2B.Failure) -> E2B.WebhookCreation {
        try await self.contract.events.webhooks.create(E2BContracts.API.Events.Webhooks.Request.Create(name: name, url: url, events: events, signatureSecret: signatureSecret, enabled: enabled))
    }
}
