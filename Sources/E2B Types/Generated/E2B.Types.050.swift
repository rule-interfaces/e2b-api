public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateBuildFileUpload: Hashable, Sendable, JSON.Coded {
        public var present: Bool
        public var url: String?
        public var headers: [String: String]?

        public init(present: Bool, url: String? = nil, headers: [String: String]? = nil) {
            self.present = present
            self.url = url
            self.headers = headers
        }
    }
}
