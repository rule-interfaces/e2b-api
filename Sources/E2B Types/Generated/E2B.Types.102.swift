public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: Int32
        public var message: String
        public var errorCode: String?

        public init(code: Int32, message: String, errorCode: String? = nil) {
            self.code = code
            self.message = message
            self.errorCode = errorCode
        }
    }
}
