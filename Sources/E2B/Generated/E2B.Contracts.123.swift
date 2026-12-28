public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Admin.Templates {
    public struct Alias: Sendable {
        package let contract: E2BContracts.API
        package let aliasId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Admin.Templates {
    public func alias(_ aliasId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> E2B.Path.Unstable.Admin.Templates.Alias { .init(contract: contract, aliasId: aliasId) }
}

extension E2B.Path.Unstable.Admin.Templates.Alias {
    public func delete() async throws(E2B.Failure) -> E2B.AdminTemplateAliasDeleted { try await self.contract.unstable.admin.templates.aliases.delete(aliasId: self.aliasId) }
}
