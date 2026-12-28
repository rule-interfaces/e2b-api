import Byte
import E2B
import E2B_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `E2B.API Tests` {}

extension `E2B.API Tests` {
    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> E2B.Path {
        E2B.Path(
            E2B.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the example of a refusal gives E2B's word for it and its message`() async {
        let e2b = Self.answering(
            .conflict,
            #"{"code":409,"message":"Project has reached its limit of 50 live secrets","error_code":"secret_limit_reached"}"#
        )

        await #expect(
            throws: E2B.Failure.refused(.conflict, code: "secret_limit_reached", reason: "Project has reached its limit of 50 live secrets")
        ) {
            _ = try await e2b.health.get()
        }
    }

    @Test(
        arguments: [
            (#"{"code":"not_found","message":"no such path"}"#, "not_found", "no such path"),
            (#"{"code":404,"message":"no such sandbox"}"#, nil, "no such sandbox"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal is read from either API, or from none of them`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let e2b = Self.answering(.notFound, body)

        await #expect(throws: E2B.Failure.refused(.notFound, code: code, reason: reason)) {
            _ = try await e2b.health.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = E2B.Failure.refused(.badRequest, code: "secret_limit_reached", reason: "too many")
        var response = HTTP.Router.Response(status: .ok)
        try E2B.Failure.refusal.serialize(failure, into: &response)

        #expect(try E2B.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `the content of a file in a volume is given as its bytes, and written as them`() async throws {
        let e2b = Self.answering(.ok, "hello")

        let content = try await e2b.volumecontent("v1").file.get(path: "/a.txt")

        #expect(Swift::String(decoding: content.map(\.bitPattern), as: UTF8.self) == "hello")
    }
}
