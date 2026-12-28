public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildLogEntry: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var message: String
        public var level: E2B.BuildLogEntry.Level
        public var step: String?

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, message: String, level: E2B.BuildLogEntry.Level, step: String? = nil) {
            self.timestamp = timestamp
            self.message = message
            self.level = level
            self.step = step
        }
    }
}

extension E2B.BuildLogEntry.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "debug": .debug
            case "info": .info
            case "warn": .warn
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debug: "debug"
        case .info: "info"
        case .warn: "warn"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension E2B.BuildLogEntry {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debug
        case info
        case warn
        case error
        case other(String)
    }
}
