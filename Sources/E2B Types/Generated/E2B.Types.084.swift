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
    public struct ListedBuild: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var template: String
        @Named("templateId")
        public var templateId: String
        public var status: E2B.ListedBuild.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("cpuCount")
        public var cpuCount: Int64
        @Named("memoryMB")
        public var memoryMb: Int64
        @Named("statusMessage")
        public var statusMessage: String?
        @Named("finishedAt")
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("maxCpuCount")
        public var maxCpuCount: Int64?
        @Named("maxMemoryMB")
        public var maxMemoryMb: Int64?
        @Named("diskSizeMB")
        public var diskSizeMb: Int64?
        @Named("envdVersion")
        public var envdVersion: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            template: String,
            templateId: String,
            status: E2B.ListedBuild.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cpuCount: Int64,
            memoryMb: Int64,
            statusMessage: String? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxCpuCount: Int64? = nil,
            maxMemoryMb: Int64? = nil,
            diskSizeMb: Int64? = nil,
            envdVersion: String? = nil
        ) {
            self.id = id
            self.template = template
            self.templateId = templateId
            self.status = status
            self.createdAt = createdAt
            self.cpuCount = cpuCount
            self.memoryMb = memoryMb
            self.statusMessage = statusMessage
            self.finishedAt = finishedAt
            self.maxCpuCount = maxCpuCount
            self.maxMemoryMb = maxMemoryMb
            self.diskSizeMb = diskSizeMb
            self.envdVersion = envdVersion
        }
    }
}

extension E2B.ListedBuild.Status {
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

extension E2B.ListedBuild {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case failed
        case success
        case other(String)
    }
}
