#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import E2B
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("E2BContracts.API.Health.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Health.Get.route) }
            Self.record("E2BContracts.API.Teams.Metrics.Max.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Teams.Metrics.Max.Get.route) }
            Self.record("E2BContracts.API.Teams.Metrics.List.route", expected: 3) { Benchmark.consume(E2BContracts.API.Teams.Metrics.List.route) }
            Self.record("E2BContracts.API.Unstable.Teams.Status.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Teams.Status.Get.route) }
            Self.record("E2BContracts.API.Unstable.Teams.Limits.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Teams.Limits.Get.route) }
            Self.record("E2BContracts.API.Unstable.Sandboxes.Record.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Sandboxes.Record.Get.route) }
            Self.record("E2BContracts.API.Unstable.Templates.Search.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Templates.Search.List.route) }
            Self.record("E2BContracts.API.Unstable.Builds.Statuses.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Builds.Statuses.Get.route) }
            Self.record("E2BContracts.API.Unstable.Builds.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Builds.List.route) }
            Self.record("E2BContracts.API.Unstable.Builds.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Builds.Get.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Sandboxes.Overview.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Sandboxes.Overview.Get.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore.Create.route", expected: 3) {
                Benchmark.consume(E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore.Create.route)
            }
            Self.record("E2BContracts.API.Unstable.Admin.Sandboxes.Builds.List.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Sandboxes.Builds.List.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Teams.Query.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Teams.Query.Create.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Teams.Bans.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Teams.Bans.Create.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels.Replace.route", expected: 3) {
                Benchmark.consume(E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels.Replace.route)
            }
            Self.record("E2BContracts.API.Unstable.Admin.Teams.Ban.Replace.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Teams.Ban.Replace.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Teams.Ban.Delete.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Teams.Ban.Delete.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Teams.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Teams.Get.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Clusters.TeamCounts.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Clusters.TeamCounts.Get.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Clusters.Teams.List.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Clusters.Teams.List.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve.Create.route", expected: 2) {
                Benchmark.consume(E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve.Create.route)
            }
            Self.record("E2BContracts.API.Unstable.Admin.Templates.Aliases.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Templates.Aliases.Create.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Templates.Aliases.Delete.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Templates.Aliases.Delete.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Templates.Defaults.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Templates.Defaults.Create.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Templates.Defaults.Update.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Templates.Defaults.Update.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Templates.Defaults.Delete.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Templates.Defaults.Delete.route) }
            Self.record("E2BContracts.API.Unstable.Admin.Templates.Lookup.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Admin.Templates.Lookup.Get.route) }
            Self.record("E2BContracts.API.Unstable.Management.Telemetry.Names.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Management.Telemetry.Names.Get.route) }
            Self.record("E2BContracts.API.Unstable.Management.Clusters.Registration.Delete.route", expected: 3) {
                Benchmark.consume(E2BContracts.API.Unstable.Management.Clusters.Registration.Delete.route)
            }
            Self.record("E2BContracts.API.Unstable.Management.Clusters.Projects.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Management.Clusters.Projects.Get.route) }
            Self.record("E2BContracts.API.Unstable.Management.Clusters.Deletion.Replace.route", expected: 3) {
                Benchmark.consume(E2BContracts.API.Unstable.Management.Clusters.Deletion.Replace.route)
            }
            Self.record("E2BContracts.API.Unstable.Management.Clusters.DestroyReadiness.Get.route", expected: 3) {
                Benchmark.consume(E2BContracts.API.Unstable.Management.Clusters.DestroyReadiness.Get.route)
            }
            Self.record("E2BContracts.API.Unstable.Management.Clusters.Delete.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Management.Clusters.Delete.route) }
            Self.record("E2BContracts.API.Unstable.Management.Projects.Members.Replace.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Management.Projects.Members.Replace.route) }
            Self.record("E2BContracts.API.Unstable.Management.Projects.Limits.Replace.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Management.Projects.Limits.Replace.route) }
            Self.record("E2BContracts.API.Unstable.Management.Projects.Settings.Replace.route", expected: 3) {
                Benchmark.consume(E2BContracts.API.Unstable.Management.Projects.Settings.Replace.route)
            }
            Self.record("E2BContracts.API.Unstable.Management.Projects.Block.Replace.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Management.Projects.Block.Replace.route) }
            Self.record("E2BContracts.API.Unstable.Management.Projects.Ban.Replace.route", expected: 3) { Benchmark.consume(E2BContracts.API.Unstable.Management.Projects.Ban.Replace.route) }
            Self.record("E2BContracts.API.Unstable.Management.Projects.Replace.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Management.Projects.Replace.route) }
            Self.record("E2BContracts.API.Unstable.Management.Projects.Delete.route", expected: 2) { Benchmark.consume(E2BContracts.API.Unstable.Management.Projects.Delete.route) }
            Self.record("E2BContracts.API.Sandboxes.Metrics.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Sandboxes.Metrics.Get.route) }
            Self.record("E2BContracts.API.Sandboxes.Metrics.List.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Metrics.List.route) }
            Self.record("E2BContracts.API.Sandboxes.Logs.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Logs.Get.route) }
            Self.record("E2BContracts.API.Sandboxes.PausedRetention.Replace.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.PausedRetention.Replace.route) }
            Self.record("E2BContracts.API.Sandboxes.Network.Replace.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Network.Replace.route) }
            Self.record("E2BContracts.API.Sandboxes.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.Sandboxes.List.route) }
            Self.record("E2BContracts.API.Sandboxes.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.Sandboxes.Create.route) }
            Self.record("E2BContracts.API.Sandboxes.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Get.route) }
            Self.record("E2BContracts.API.Sandboxes.Delete.route", expected: 2) { Benchmark.consume(E2BContracts.API.Sandboxes.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("E2BContracts.API.Sandboxes.Pause.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Pause.route) }
            Self.record("E2BContracts.API.Sandboxes.Resume.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Resume.route) }
            Self.record("E2BContracts.API.Sandboxes.Fork.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Fork.route) }
            Self.record("E2BContracts.API.Sandboxes.Connect.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Connect.route) }
            Self.record("E2BContracts.API.Sandboxes.Timeout.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Timeout.route) }
            Self.record("E2BContracts.API.Sandboxes.Refresh.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Refresh.route) }
            Self.record("E2BContracts.API.Sandboxes.Snapshots.route", expected: 3) { Benchmark.consume(E2BContracts.API.Sandboxes.Snapshots.route) }
            Self.record("E2BContracts.API.V2.Sandboxes.Logs.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.V2.Sandboxes.Logs.Get.route) }
            Self.record("E2BContracts.API.V2.Sandboxes.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.V2.Sandboxes.List.route) }
            Self.record("E2BContracts.API.V2.Sandboxes.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.V2.Sandboxes.Create.route) }
            Self.record("E2BContracts.API.V2.Sandboxes.Connect.route", expected: 3) { Benchmark.consume(E2BContracts.API.V2.Sandboxes.Connect.route) }
            Self.record("E2BContracts.API.V2.Templates.Builds.Start.route", expected: 3) { Benchmark.consume(E2BContracts.API.V2.Templates.Builds.Start.route) }
            Self.record("E2BContracts.API.V2.Templates.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.V2.Templates.List.route) }
            Self.record("E2BContracts.API.V2.Templates.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.V2.Templates.Get.route) }
            Self.record("E2BContracts.API.V2.Templates.Update.route", expected: 2) { Benchmark.consume(E2BContracts.API.V2.Templates.Update.route) }
            Self.record("E2BContracts.API.Snapshots.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.Snapshots.List.route) }
            Self.record("E2BContracts.API.V3.Templates.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.V3.Templates.Create.route) }
            Self.record("E2BContracts.API.Templates.Files.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Templates.Files.Get.route) }
            Self.record("E2BContracts.API.Templates.Builds.Status.Get.route", expected: 4) { Benchmark.consume(E2BContracts.API.Templates.Builds.Status.Get.route) }
            Self.record("E2BContracts.API.Templates.Builds.Logs.Get.route", expected: 4) { Benchmark.consume(E2BContracts.API.Templates.Builds.Logs.Get.route) }
            Self.record("E2BContracts.API.Templates.Builds.List.route", expected: 4) { Benchmark.consume(E2BContracts.API.Templates.Builds.List.route) }
            Self.record("E2BContracts.API.Templates.Tags.Groups.List.route", expected: 3) { Benchmark.consume(E2BContracts.API.Templates.Tags.Groups.List.route) }
            Self.record("E2BContracts.API.Templates.Tags.Count.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Templates.Tags.Count.Get.route) }
            Self.record("E2BContracts.API.Templates.Tags.Exists.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Templates.Tags.Exists.Get.route) }
            Self.record("E2BContracts.API.Templates.Tags.Assignments.List.route", expected: 4) { Benchmark.consume(E2BContracts.API.Templates.Tags.Assignments.List.route) }
            Self.record("E2BContracts.API.Templates.Tags.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.Templates.Tags.Create.route) }
            Self.record("E2BContracts.API.Templates.Tags.Delete.route", expected: 2) { Benchmark.consume(E2BContracts.API.Templates.Tags.Delete.route) }
            Self.record("E2BContracts.API.Templates.Tags.List.route", expected: 4) { Benchmark.consume(E2BContracts.API.Templates.Tags.List.route) }
            Self.record("E2BContracts.API.Templates.Aliases.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Templates.Aliases.Get.route) }
            Self.record("E2BContracts.API.Templates.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.Templates.List.route) }
            Self.record("E2BContracts.API.Templates.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Templates.Get.route) }
            Self.record("E2BContracts.API.Templates.Update.route", expected: 2) { Benchmark.consume(E2BContracts.API.Templates.Update.route) }
            Self.record("E2BContracts.API.Templates.Delete.route", expected: 3) { Benchmark.consume(E2BContracts.API.Templates.Delete.route) }
            Self.record("E2BContracts.API.DefaultTemplates.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.DefaultTemplates.List.route) }
            Self.record("E2BContracts.API.Nodes.Sandboxes.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Nodes.Sandboxes.Get.route) }
            Self.record("E2BContracts.API.Nodes.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.Nodes.List.route) }
            Self.record("E2BContracts.API.Nodes.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Nodes.Get.route) }
            Self.record("E2BContracts.API.Nodes.Update.route", expected: 2) { Benchmark.consume(E2BContracts.API.Nodes.Update.route) }
            Self.record("E2BContracts.API.Admin.Teams.Sandboxes.Kill.Create.route", expected: 3) { Benchmark.consume(E2BContracts.API.Admin.Teams.Sandboxes.Kill.Create.route) }
            Self.record("E2BContracts.API.Admin.Teams.Builds.Cancel.Create.route", expected: 3) { Benchmark.consume(E2BContracts.API.Admin.Teams.Builds.Cancel.Create.route) }
            Self.record("E2BContracts.API.Admin.Teams.ApiKeys.List.route", expected: 3) { Benchmark.consume(E2BContracts.API.Admin.Teams.ApiKeys.List.route) }
            Self.record("E2BContracts.API.Admin.Teams.ApiKeys.Create.route", expected: 3) { Benchmark.consume(E2BContracts.API.Admin.Teams.ApiKeys.Create.route) }
            Self.record("E2BContracts.API.Admin.Teams.ApiKeys.Delete.route", expected: 3) { Benchmark.consume(E2BContracts.API.Admin.Teams.ApiKeys.Delete.route) }
            Self.record("E2BContracts.API.Admin.Sandboxes.RunningCounts.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Admin.Sandboxes.RunningCounts.Get.route) }
            Self.record("E2BContracts.API.Admin.Sandboxes.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Admin.Sandboxes.Get.route) }
            Self.record("E2BContracts.API.ApiKeys.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.ApiKeys.List.route) }
            Self.record("E2BContracts.API.ApiKeys.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.ApiKeys.Create.route) }
            Self.record("E2BContracts.API.ApiKeys.Update.route", expected: 2) { Benchmark.consume(E2BContracts.API.ApiKeys.Update.route) }
            Self.record("E2BContracts.API.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(E2BContracts.API.ApiKeys.Delete.route) }
            Self.record("E2BContracts.API.Volumes.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.Volumes.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("E2BContracts.API.Volumes.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.Volumes.Create.route) }
            Self.record("E2BContracts.API.Volumes.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Volumes.Get.route) }
            Self.record("E2BContracts.API.Volumes.Delete.route", expected: 2) { Benchmark.consume(E2BContracts.API.Volumes.Delete.route) }
            Self.record("E2BContracts.API.Secrets.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.Secrets.List.route) }
            Self.record("E2BContracts.API.Secrets.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.Secrets.Create.route) }
            Self.record("E2BContracts.API.Secrets.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Secrets.Get.route) }
            Self.record("E2BContracts.API.Secrets.Update.route", expected: 2) { Benchmark.consume(E2BContracts.API.Secrets.Update.route) }
            Self.record("E2BContracts.API.Secrets.Delete.route", expected: 2) { Benchmark.consume(E2BContracts.API.Secrets.Delete.route) }
            Self.record("E2BContracts.API.Clusters.Rigs.Capacity.Replace.route", expected: 4) { Benchmark.consume(E2BContracts.API.Clusters.Rigs.Capacity.Replace.route) }
            Self.record("E2BContracts.API.Clusters.Rigs.Instances.Delete.route", expected: 3) { Benchmark.consume(E2BContracts.API.Clusters.Rigs.Instances.Delete.route) }
            Self.record("E2BContracts.API.Clusters.Rigs.Instances.List.route", expected: 4) { Benchmark.consume(E2BContracts.API.Clusters.Rigs.Instances.List.route) }
            Self.record("E2BContracts.API.Clusters.Rigs.Errors.List.route", expected: 4) { Benchmark.consume(E2BContracts.API.Clusters.Rigs.Errors.List.route) }
            Self.record("E2BContracts.API.Clusters.Rigs.List.route", expected: 3) { Benchmark.consume(E2BContracts.API.Clusters.Rigs.List.route) }
            Self.record("E2BContracts.API.Events.Sandboxes.ListSandboxId.route", expected: 2) { Benchmark.consume(E2BContracts.API.Events.Sandboxes.ListSandboxId.route) }
            Self.record("E2BContracts.API.Events.Sandboxes.ListQuery.route", expected: 2) { Benchmark.consume(E2BContracts.API.Events.Sandboxes.ListQuery.route) }
            Self.record("E2BContracts.API.Events.Webhooks.Deliveries.List.route", expected: 3) { Benchmark.consume(E2BContracts.API.Events.Webhooks.Deliveries.List.route) }
            Self.record("E2BContracts.API.Events.Webhooks.Stats.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Events.Webhooks.Stats.Get.route) }
            Self.record("E2BContracts.API.Events.Webhooks.List.route", expected: 2) { Benchmark.consume(E2BContracts.API.Events.Webhooks.List.route) }
            Self.record("E2BContracts.API.Events.Webhooks.Create.route", expected: 2) { Benchmark.consume(E2BContracts.API.Events.Webhooks.Create.route) }
            Self.record("E2BContracts.API.Events.Webhooks.Get.route", expected: 2) { Benchmark.consume(E2BContracts.API.Events.Webhooks.Get.route) }
            Self.record("E2BContracts.API.Events.Webhooks.Update.route", expected: 2) { Benchmark.consume(E2BContracts.API.Events.Webhooks.Update.route) }
            Self.record("E2BContracts.API.Events.Webhooks.Delete.route", expected: 2) { Benchmark.consume(E2BContracts.API.Events.Webhooks.Delete.route) }
            Self.record("E2BContracts.API.Volumecontent.Path.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Volumecontent.Path.Get.route) }
            Self.record("E2BContracts.API.Volumecontent.Path.Update.route", expected: 3) { Benchmark.consume(E2BContracts.API.Volumecontent.Path.Update.route) }
            Self.record("E2BContracts.API.Volumecontent.Path.Delete.route", expected: 3) { Benchmark.consume(E2BContracts.API.Volumecontent.Path.Delete.route) }
            Self.record("E2BContracts.API.Volumecontent.Dir.List.route", expected: 3) { Benchmark.consume(E2BContracts.API.Volumecontent.Dir.List.route) }
            Self.record("E2BContracts.API.Volumecontent.Dir.Create.route", expected: 3) { Benchmark.consume(E2BContracts.API.Volumecontent.Dir.Create.route) }
            Self.record("E2BContracts.API.Volumecontent.File.Get.route", expected: 3) { Benchmark.consume(E2BContracts.API.Volumecontent.File.Get.route) }
            Self.record("E2BContracts.API.Volumecontent.File.Replace.route", expected: 3) { Benchmark.consume(E2BContracts.API.Volumecontent.File.Replace.route) }
            Self.record("E2B.Joined.Fields.shape", expected: 2) { Benchmark.consume(E2B.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("E2B.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(E2B.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("E2B.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try E2B.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: E2B.Joined<Swift.Int64> = [1, 2]
                Self.record("E2B.Joined.Fields.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try E2B.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {} }
            }
        }
    }
#endif
