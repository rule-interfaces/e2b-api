public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VolumeEntryStat: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: E2B.VolumeEntryStat.TypeValue
        public var path: String
        public var size: Int64
        public var mode: UInt32
        public var uid: UInt32
        public var gid: UInt32
        public var atime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var mtime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var ctime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var target: String?

        public init(
            name: String,
            type: E2B.VolumeEntryStat.TypeValue,
            path: String,
            size: Int64,
            mode: UInt32,
            uid: UInt32,
            gid: UInt32,
            atime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            mtime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            ctime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            target: String? = nil
        ) {
            self.name = name
            self.type = type
            self.path = path
            self.size = size
            self.mode = mode
            self.uid = uid
            self.gid = gid
            self.atime = atime
            self.mtime = mtime
            self.ctime = ctime
            self.target = target
        }
    }
}

extension E2B.VolumeEntryStat.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "file": .file
            case "directory": .directory
            case "symlink": .symlink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .file: "file"
        case .directory: "directory"
        case .symlink: "symlink"
        case .other(let value): value
        }
    }
}

extension E2B.VolumeEntryStat {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case file
        case directory
        case symlink
        case other(String)
    }
}
