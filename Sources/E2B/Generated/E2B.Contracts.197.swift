public import Coder
public import E2B_Types
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_9562

extension E2B.Path.Events.Webhook {
    public struct Deliveries: Sendable {
        package let contract: E2BContracts.API
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Events.Webhook {
    public var deliveries: E2B.Path.Events.Webhook.Deliveries { .init(contract: contract, webhookId: webhookId) }
}

extension E2B.Path.Events.Webhook.Deliveries {
    public func list(
        cursor: String? = nil,
        limit: Int32? = nil,
        orderAsc: Bool? = nil,
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deliveryStatus: E2B.Joined<E2BContracts.API.Events.Webhooks.Deliveries.Request.ListQuery.DeliveryStatus>? = nil,
        eventType: E2B.Joined<String>? = nil
    ) async throws(E2B.Failure) -> E2B.WebhookDeliveriesListPayload {
        try await self.contract.events.webhooks.deliveries.list(
            webhookId: self.webhookId,
            E2BContracts.API.Events.Webhooks.Deliveries.Request.ListQuery(
                cursor: cursor,
                limit: limit,
                orderAsc: orderAsc,
                start: start,
                end: end,
                deliveryStatus: deliveryStatus,
                eventType: eventType
            )
        )
    }
}
