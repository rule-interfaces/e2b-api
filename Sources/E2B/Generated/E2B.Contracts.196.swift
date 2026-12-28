public import Coder
public import E2B_Types
public import IETF_RFC_3986
public import IETF_RFC_9562

extension E2B.Path.Events {
    public struct Webhook: Sendable {
        package let contract: E2BContracts.API
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Events {
    public func webhook(_ webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> E2B.Path.Events.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension E2B.Path.Events.Webhook {
    public func get() async throws(E2B.Failure) -> E2B.WebhookDetail { try await self.contract.events.webhooks.get(webhookId: self.webhookId) }

    public func update(
        enabled: Bool? = nil,
        name: String? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        events: [String]? = nil,
        signatureSecret: String? = nil
    ) async throws(E2B.Failure) -> E2B.WebhookDetail {
        try await self.contract.events.webhooks.update(
            webhookId: self.webhookId,
            E2BContracts.API.Events.Webhooks.Request.Update(enabled: enabled, name: name, url: url, events: events, signatureSecret: signatureSecret)
        )
    }

    public func delete() async throws(E2B.Failure) { try await self.contract.events.webhooks.delete(webhookId: self.webhookId) }
}
