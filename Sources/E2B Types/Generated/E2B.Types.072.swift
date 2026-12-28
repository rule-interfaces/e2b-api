public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secret: Hashable, Sendable, JSON.Coded {
        @Named("secretID")
        public var secretId: String
        public var name: String
        @Named("currentVersion")
        public var currentVersion: Int64
        public var metadata: [String: String]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("randomizedPlaceholder")
        public var randomizedPlaceholder: Bool?
        public var placeholder: String?

        public init(
            secretId: String,
            name: String,
            currentVersion: Int64,
            metadata: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            randomizedPlaceholder: Bool? = nil,
            placeholder: String? = nil
        ) {
            self.secretId = secretId
            self.name = name
            self.currentVersion = currentVersion
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.randomizedPlaceholder = randomizedPlaceholder
            self.placeholder = placeholder
        }
    }
}
