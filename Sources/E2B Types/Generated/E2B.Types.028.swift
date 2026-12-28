import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSettings: Hashable, Sendable, JSON.Coded {
        @Named("sandboxSettings")
        public var sandboxSettings: E2B.SandboxSettings

        public init(sandboxSettings: E2B.SandboxSettings) {
            self.sandboxSettings = sandboxSettings
        }
    }
}
