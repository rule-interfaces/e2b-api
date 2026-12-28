import Byte
import E2B
import E2B_Test_Support
import Testing

@Suite struct `E2B.API.Laws Tests` {}

extension `E2B.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: E2B.API.Call = .sandboxes(.delete(.init(sandboxId: "i1")))
        let api = E2B.API(sending: { request in
            guard request.method == .delete, request.target.reference == "/sandboxes/i1" else {
                return HTTP.Router.Response(status: .notFound)
            }
            return HTTP.Router.Response(status: .noContent)
        })

        #expect(try E2B.API.router.request(for: call).target.reference == "/sandboxes/i1")
        #expect(try E2B.API.Laws.reads(call))
        try await E2B.Path(api).sandbox("i1").delete()
    }
}
