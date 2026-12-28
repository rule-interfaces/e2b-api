public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildInfo: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: E2B.BuildInfo.Status
        @Named("cpuCount")
        public var cpuCount: Int64
        @Named("memoryMB")
        public var memoryMb: Int64
        public var names: [String]?
        @Named("finishedAt")
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("statusMessage")
        public var statusMessage: String?
        @Named("maxCpuCount")
        public var maxCpuCount: Int64?
        @Named("maxMemoryMB")
        public var maxMemoryMb: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: E2B.BuildInfo.Status,
            cpuCount: Int64,
            memoryMb: Int64,
            names: [String]? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statusMessage: String? = nil,
            maxCpuCount: Int64? = nil,
            maxMemoryMb: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.status = status
            self.cpuCount = cpuCount
            self.memoryMb = memoryMb
            self.names = names
            self.finishedAt = finishedAt
            self.statusMessage = statusMessage
            self.maxCpuCount = maxCpuCount
            self.maxMemoryMb = maxMemoryMb
        }
    }
}

extension E2B.BuildInfo.Status {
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

extension E2B.BuildInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case failed
        case success
        case other(String)
    }
}
