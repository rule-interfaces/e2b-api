public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminSandbox: Hashable, Sendable, JSON.Coded {
        @Named("sandboxID")
        public var sandboxId: String
        @Named("teamID")
        public var teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var state: E2B.AdminSandbox.State

        public init(sandboxId: String, teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, state: E2B.AdminSandbox.State) {
            self.sandboxId = sandboxId
            self.teamId = teamId
            self.state = state
        }
    }
}

extension E2B.AdminSandbox.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "paused": .paused
            case "killed": .killed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .paused: "paused"
        case .killed: "killed"
        case .other(let value): value
        }
    }
}

extension E2B.AdminSandbox {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case paused
        case killed
        case other(String)
    }
}
