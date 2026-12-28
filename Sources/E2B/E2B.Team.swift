public import IETF_RFC_9110

extension E2B {
    @frozen public struct Team: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension E2B.Team: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension E2B.Team: LosslessStringConvertible {
    public init(_ description: Swift.String) {
        self.init(rawValue: description)
    }

    public var description: Swift.String { rawValue }
}

extension E2B.Team {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-Team-ID") }
}
