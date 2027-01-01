import E2B
import Testing

@Suite struct `E2B.Key Tests` {}

extension `E2B.Key Tests` {
    @Test
    func `a key made from text is written as that text`() {
        let text = Swift::String(repeating: "k", count: 8)
        let key = E2B.Key(text)

        #expect(key.description == "kkkkkkkk")
        #expect(key.rawValue == "kkkkkkkk")
    }
}
