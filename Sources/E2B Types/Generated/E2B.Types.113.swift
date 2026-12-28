import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentifierMaskingDetails: Hashable, Sendable, JSON.Coded {
        public var prefix: String
        @Named("valueLength")
        public var valueLength: Int64
        @Named("maskedValuePrefix")
        public var maskedValuePrefix: String
        @Named("maskedValueSuffix")
        public var maskedValueSuffix: String

        public init(prefix: String, valueLength: Int64, maskedValuePrefix: String, maskedValueSuffix: String) {
            self.prefix = prefix
            self.valueLength = valueLength
            self.maskedValuePrefix = maskedValuePrefix
            self.maskedValueSuffix = maskedValueSuffix
        }
    }
}
