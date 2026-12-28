import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminSandboxBuildList: Hashable, Sendable, JSON.Coded {
        public var items: [E2B.AdminSandboxBuild]
        public var total: Int64
        @Named("snapshotTemplateID")
        public var snapshotTemplateId: String?

        public init(items: [E2B.AdminSandboxBuild], total: Int64, snapshotTemplateId: String? = nil) {
            self.items = items
            self.total = total
            self.snapshotTemplateId = snapshotTemplateId
        }
    }
}
