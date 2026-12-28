#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import E2B
    import E2B_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Origin of the cloud`() {
            Self.record("E2B.origin(of:)", expected: 5) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try E2B.origin())
                } catch {}
            }
        }

        @Test
        func `Client with the API key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.e2b.app")
            let key: E2B.Key = "e2b_key"
            Self.record("E2B.client(at:key:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try E2B.client(at: origin, key: key, over: network))
                } catch {}
            }
        }

        @Test
        func `Client with a token and its team`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.e2b.app")
            let token: E2B.Token = "token"
            let team: E2B.Team = "team"
            Self.record("E2B.client(at:token:team:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try E2B.client(at: origin, token: token, team: team, over: network))
                } catch {}
            }
        }
    }
#endif
