import Byte
import E2B
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `E2B.Failure Tests` {}

extension `E2B.Failure Tests` {
    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = E2B.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: E2B.Failure.unreadable) {
            _ = try await E2B.Path(api).volumes.list()
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: E2B.Failure.unreachable) {
                _ = try await E2B.Path(E2B.API(over: network)).volumes.list()
            }
        }
    #endif
}
