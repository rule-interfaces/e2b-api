import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsStatusesResponse: Hashable, Sendable, JSON.Coded {
        @Named("buildStatuses")
        public var buildStatuses: [E2B.BuildStatusItem]

        public init(buildStatuses: [E2B.BuildStatusItem]) {
            self.buildStatuses = buildStatuses
        }
    }
}
