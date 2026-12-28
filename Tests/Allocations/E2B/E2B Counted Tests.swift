#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Coder
    import E2B
    import HTTP
    import HTTP_Router
    import IETF_RFC_9562
    import Testing

    extension Allocations {
        @Test
        func `Requests with a list of identifiers`() {
            let ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>] = [.init(text: "14c1560e-2749-4522-bb62-d1458451830a")]
            let joined = E2B.Joined(ids)
            Self.record("E2BContracts.API.Unstable.Admin.Teams.Bans.Request.Create.init(teamIds:)", expected: 0) {
                Benchmark.consume(E2BContracts.API.Unstable.Admin.Teams.Bans.Request.Create(teamIds: ids))
            }
            Self.record("E2BContracts.API.Unstable.Builds.Statuses.Request.GetQuery.init(buildIds:)", expected: 0) {
                Benchmark.consume(E2BContracts.API.Unstable.Builds.Statuses.Request.GetQuery(buildIds: joined))
            }
        }

        @Test
        func `Calls with a list of identifiers`() async {
            let ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>] = [.init(text: "14c1560e-2749-4522-bb62-d1458451830a")]
            let joined = E2B.Joined(ids)
            let api = E2B.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
            })
            let path = E2B.Path(api)
            await Self.record("E2B.Path.Unstable.Admin.Teams.Bans.create(teamIds:)") {
                do throws(E2B.Failure) {
                    Benchmark.consume(try await api.unstable.admin.teams.bans.create(E2BContracts.API.Unstable.Admin.Teams.Bans.Request.Create(teamIds: ids)))
                } catch {}
            } _: {
                do throws(E2B.Failure) {
                    Benchmark.consume(try await path.unstable.admin.teams.bans.create(teamIds: ids))
                } catch {}
            }
            await Self.record("E2B.Path.Unstable.Builds.Statuses.get(buildIds:)") {
                do throws(E2B.Failure) {
                    Benchmark.consume(try await api.unstable.builds.statuses.get(E2BContracts.API.Unstable.Builds.Statuses.Request.GetQuery(buildIds: joined)))
                } catch {}
            } _: {
                do throws(E2B.Failure) {
                    Benchmark.consume(try await path.unstable.builds.statuses.get(buildIds: joined))
                } catch {}
            }
        }
    }
#endif
