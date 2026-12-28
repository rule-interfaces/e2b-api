public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildStatusItem: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: E2B.BuildStatusItem.Status
        @Named("finishedAt")
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("statusMessage")
        public var statusMessage: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, status: E2B.BuildStatusItem.Status, finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, statusMessage: String? = nil) {
            self.id = id
            self.status = status
            self.finishedAt = finishedAt
            self.statusMessage = statusMessage
        }
    }
}

extension E2B.BuildStatusItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "building": .building
            case "failed": .failed
            case "success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .building: "building"
        case .failed: "failed"
        case .success: "success"
        case .other(let value): value
        }
    }
}

extension E2B.BuildStatusItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case failed
        case success
        case other(String)
    }
}
