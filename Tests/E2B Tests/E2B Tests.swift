#if HTTPClient
    import Byte
    import Domain
    import E2B
    import E2B_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `E2B Tests` {}

    extension `E2B Tests` {
        private static func sent(
            _ make: (IETF.RFC.`3986`.URI, HTTP.Client) throws -> HTTP.Client,
            status: IETF.RFC.`9110`.Status = .noContent,
            call: (E2B.Path) async throws -> Void
        ) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: status, headers: [], content: [])
            }
            let client = try make(E2B.origin(), network)
            try await call(E2B.Path(E2B.API(over: client)))
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request with the API key`() async throws {
            let request = try await Self.sent(
                { try E2B.client(at: $0, key: "e2b_key", over: $1) },
                call: { try await $0.sandbox("i1").timeout(timeout: 60) }
            )

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.e2b.app/sandboxes/i1/timeout")
            #expect(request.headers[E2B.Key.field].map(\.text) == ["e2b_key"])
            #expect(request.headers[.authorization].isEmpty)
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"timeout":60}"#)
        }

        @Test
        func `the client sends a token and the team it acts for, to the domain given`() async throws {
            let request = try await Self.sent(
                { _, network in try E2B.client(at: E2B.origin(of: Domain("e2b.example.com")), token: "token", team: "team", over: network) },
                call: { try await $0.sandbox("i1").refresh() }
            )

            #expect(request.target.reference == "https://api.e2b.example.com/sandboxes/i1/refreshes")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
            #expect(request.headers[E2B.Team.field].map(\.text) == ["team"])
            #expect(request.headers[E2B.Key.field].isEmpty)
        }
    }
#endif
