#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Coder
    import E2B_Types
    import IETF_RFC_9562
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Replies with a list of identifiers`() {
            let ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>] = [.init(text: "14c1560e-2749-4522-bb62-d1458451830a")]
            Self.record("E2B.AdminTeamsBanResult.init(banned:notFound:failed:)", expected: 0) {
                Benchmark.consume(E2B.AdminTeamsBanResult(banned: [], notFound: ids, failed: []))
            }
            Self.record("E2B.ManagementClusterProjects.init(projectIds:)", expected: 0) {
                Benchmark.consume(E2B.ManagementClusterProjects(projectIds: ids))
            }
        }

        @Test
        func `A value read through alternatives`() {
            let bytes = "1".utf8.map(Byte.init(bitPattern:))
            let alternatives = E2B.Alternatives<Bool>(read: { _ in true }, write: { _ in .null })
            Self.record("E2B.Alternatives.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    Benchmark.consume(try alternatives.parse(bytes.span))
                } catch {}
            }
        }
    }
#endif
