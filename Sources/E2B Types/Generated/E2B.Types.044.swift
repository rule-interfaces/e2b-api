public import JSON

extension E2B {
    public enum FromImageRegistry: Hashable, Sendable, JSON.Coded {
        indirect case awsRegistry(E2B.AWSRegistry)
        indirect case gcpRegistry(E2B.GCPRegistry)
        indirect case generalRegistry(E2B.GeneralRegistry)
        case other(JSON)
    }
}

extension E2B.FromImageRegistry {
    public static var coder: E2B.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("aws") { return .awsRegistry(try E2B.AWSRegistry.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("registry") { return .generalRegistry(try E2B.GeneralRegistry.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gcp") { return .gcpRegistry(try E2B.GCPRegistry.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsRegistry(let value): try E2B.AWSRegistry.coder.json(value)
                case .gcpRegistry(let value): try E2B.GCPRegistry.coder.json(value)
                case .generalRegistry(let value): try E2B.GeneralRegistry.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
