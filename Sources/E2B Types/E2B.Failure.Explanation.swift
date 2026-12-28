import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("error_code")
        public var name: Swift.String?
        public var code: JSON?
        public var message: Swift.String?

        public init(name: Swift.String? = nil, code: JSON? = nil, message: Swift.String? = nil) {
            self.name = name
            self.code = code
            self.message = message
        }
    }
}
