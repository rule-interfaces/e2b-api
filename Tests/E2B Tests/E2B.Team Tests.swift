import E2B
import Testing

@Suite struct `E2B.Team Tests` {}

extension `E2B.Team Tests` {
    @Test
    func `a team made from text is written as that text`() {
        let text = Swift::String(repeating: "t", count: 8)
        let team = E2B.Team(text)

        #expect(team.description == "tttttttt")
        #expect(team.rawValue == "tttttttt")
    }
}
