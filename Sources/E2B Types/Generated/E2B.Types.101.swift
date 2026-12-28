import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxLifecycle: Hashable, Sendable, JSON.Coded {
        @Named("autoResume")
        public var autoResume: Bool
        @Named("onTimeout")
        public var onTimeout: E2B.SandboxLifecycle.OnTimeout

        public init(autoResume: Bool, onTimeout: E2B.SandboxLifecycle.OnTimeout) {
            self.autoResume = autoResume
            self.onTimeout = onTimeout
        }
    }
}

extension E2B.SandboxLifecycle.OnTimeout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kill": .kill
            case "pause": .pause
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kill: "kill"
        case .pause: "pause"
        case .other(let value): value
        }
    }
}

extension E2B.SandboxLifecycle {
    public enum OnTimeout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kill
        case pause
        case other(String)
    }
}
