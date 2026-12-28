#if HTTPClient
    public import Domain
    public import E2B
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110

    extension E2B {
        public static func origin(of domain: Domain? = nil) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://api.\(domain?.name ?? "e2b.app")")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: E2B.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: E2B.Key.field, value: try .init(key.description)))
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: E2B.Token,
            team: E2B.Team? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            var origin = client.origin(origin)
            if let team {
                origin = origin.header(IETF.RFC.`9110`.Field(name: E2B.Team.field, value: try .init(team.description)))
            }
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try origin.bearer(bearer)
        }
    }
#endif
