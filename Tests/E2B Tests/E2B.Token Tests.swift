import E2B
import Testing

@Suite struct `E2B.Token Tests` {}

extension `E2B.Token Tests` {
    @Test
    func `a token made from text is written as that text`() {
        let text = Swift::String(repeating: "t", count: 8)
        let token = E2B.Token(text)

        #expect(token.description == "tttttttt")
        #expect(token.rawValue == "tttttttt")
    }
}
