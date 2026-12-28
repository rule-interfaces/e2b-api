import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateStep: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var args: [String]?
        @Named("filesHash")
        public var filesHash: String?
        public var force: Bool?

        public init(type: String, args: [String]? = nil, filesHash: String? = nil, force: Bool? = nil) {
            self.type = type
            self.args = args
            self.filesHash = filesHash
            self.force = force
        }
    }
}
