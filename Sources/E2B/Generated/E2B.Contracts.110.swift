public import Coder
public import E2B_Types
public import Form
public import Form_IETF_RFC_4122
public import IETF_RFC_9562

extension E2B.Path.Unstable.Builds {
    public struct Statuses: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Builds {
    public var statuses: E2B.Path.Unstable.Builds.Statuses { .init(contract: contract) }
}

extension E2B.Path.Unstable.Builds.Statuses {
    public func get(buildIds: E2B.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>) async throws(E2B.Failure) -> E2B.BuildsStatusesResponse {
        try await self.contract.unstable.builds.statuses.get(E2BContracts.API.Unstable.Builds.Statuses.Request.GetQuery(buildIds: buildIds))
    }
}
