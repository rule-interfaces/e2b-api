public import E2B_Types

extension E2B {
    public struct Path: Sendable {
        package let contract: E2BContracts.API

        public init(_ api: E2BContracts.API) { contract = api }
    }
}
