public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxForkResult: Hashable, Sendable, JSON.Coded {
        public var sandbox: E2B.Sandbox?
        public var error: E2B.Error?

        public init(sandbox: E2B.Sandbox? = nil, error: E2B.Error? = nil) {
            self.sandbox = sandbox
            self.error = error
        }
    }
}
