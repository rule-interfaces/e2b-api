public import Coder
public import E2B_Types
public import IETF_RFC_3339
public import IETF_RFC_9562

extension E2B.Path.Events.Webhook {
    public struct Stats: Sendable {
        package let contract: E2BContracts.API
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Events.Webhook {
    public var stats: E2B.Path.Events.Webhook.Stats { .init(contract: contract, webhookId: webhookId) }
}

extension E2B.Path.Events.Webhook.Stats {
    public func get(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(E2B.Failure) -> E2B.WebhookDeliveryStats {
        try await self.contract.events.webhooks.stats.get(webhookId: self.webhookId, E2BContracts.API.Events.Webhooks.Stats.Request.GetQuery(start: start, end: end))
    }
}
