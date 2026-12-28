import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSRegistry: Hashable, Sendable, JSON.Coded {
        public let type: E2B.AWSRegistry.TypeValue
        @Named("awsAccessKeyId")
        public var awsAccessKeyId: String
        @Named("awsSecretAccessKey")
        public var awsSecretAccessKey: String
        @Named("awsRegion")
        public var awsRegion: String

        public init(awsAccessKeyId: String, awsSecretAccessKey: String, awsRegion: String) {
            self.awsAccessKeyId = awsAccessKeyId
            self.awsSecretAccessKey = awsSecretAccessKey
            self.awsRegion = awsRegion
            self.type = .aws
        }

        private init(type: E2B.AWSRegistry.TypeValue, awsAccessKeyId: String, awsSecretAccessKey: String, awsRegion: String) {
            self.type = type
            self.awsAccessKeyId = awsAccessKeyId
            self.awsSecretAccessKey = awsSecretAccessKey
            self.awsRegion = awsRegion
        }
    }
}

extension E2B.AWSRegistry.TypeValue {
    public var description: String { rawValue }
}

extension E2B.AWSRegistry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aws
    }
}
