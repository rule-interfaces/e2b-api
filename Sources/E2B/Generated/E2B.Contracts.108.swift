public import E2B_Types

extension E2B.Path.Unstable.Templates {
    public struct Search: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Templates {
    public var search: E2B.Path.Unstable.Templates.Search { .init(contract: contract) }
}

extension E2B.Path.Unstable.Templates.Search {
    public func list(
        search: String? = nil,
        sort: E2BContracts.API.Unstable.Templates.Search.Request.ListQuery.Sort? = nil,
        public: Bool? = nil,
        limit: Int32? = nil,
        cursor: String? = nil
    ) async throws(E2B.Failure) -> E2B.TemplateSearchResponse {
        try await self.contract.unstable.templates.search.list(E2BContracts.API.Unstable.Templates.Search.Request.ListQuery(search: search, sort: sort, public: `public`, limit: limit, cursor: cursor))
    }
}
