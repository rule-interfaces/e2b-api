# e2b-api

An unofficial interface for the E2B API. Not affiliated with or endorsed by E2B.

The E2B API as Swift values: contracts, types and a chain of calls, generated from E2B's own OpenAPI description

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/e2b-api", branch: "main")`
- `.product(name: "E2B", package: "e2b-api")`
- `.product(name: "E2B HTTP Client", package: "e2b-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "E2B Test Support", package: "e2b-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "E2B Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing. The content of a volume takes that volume's own token: make its client with `E2B.client(at:token:over:)`.

## Products

- `E2B` (library)
- `E2B HTTP Client` (library)
- `E2B Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### E2B

- `E2B.API` (typealias)
- `E2B.Joined` (struct)
- `E2B.Joined.Fields` (struct)
- `E2B.Joined.Fields.Buffer` (typealias)
- `E2B.Joined.Fields.Failure` (typealias)
- `E2B.Joined.Fields.Input` (typealias)
- `E2B.Joined.Fields.Output` (typealias)
- `E2B.Key` (struct)
- `E2B.Path` (struct)
- `E2B.Path.Admin` (struct)
- `E2B.Path.Admin.Sandbox` (struct)
- `E2B.Path.Admin.Sandboxes` (struct)
- `E2B.Path.Admin.Sandboxes.RunningCounts` (struct)
- `E2B.Path.Admin.Team` (struct)
- `E2B.Path.Admin.Team.ApiKey` (struct)
- `E2B.Path.Admin.Team.ApiKeys` (struct)
- `E2B.Path.Admin.Team.Builds` (struct)
- `E2B.Path.Admin.Team.Builds.Cancel` (struct)
- `E2B.Path.Admin.Team.Sandboxes` (struct)
- `E2B.Path.Admin.Team.Sandboxes.Kill` (struct)
- `E2B.Path.Admin.Teams` (struct)
- `E2B.Path.ApiKey` (struct)
- `E2B.Path.ApiKeys` (struct)
- `E2B.Path.Cluster` (struct)
- `E2B.Path.Cluster.Rig` (struct)
- `E2B.Path.Cluster.Rig.Capacity` (struct)
- `E2B.Path.Cluster.Rig.Errors` (struct)
- `E2B.Path.Cluster.Rig.Instances` (struct)
- `E2B.Path.Cluster.Rigs` (struct)
- `E2B.Path.Cluster.Rigs.Instance` (struct)
- `E2B.Path.Cluster.Rigs.Instances` (struct)
- `E2B.Path.Clusters` (struct)
- `E2B.Path.DefaultTemplates` (struct)
- `E2B.Path.Events` (struct)
- `E2B.Path.Events.Sandbox` (struct)
- `E2B.Path.Events.Sandboxes` (struct)
- `E2B.Path.Events.Webhook` (struct)
- `E2B.Path.Events.Webhook.Deliveries` (struct)
- `E2B.Path.Events.Webhook.Stats` (struct)
- `E2B.Path.Events.Webhooks` (struct)
- `E2B.Path.Health` (struct)
- `E2B.Path.Node` (struct)
- `E2B.Path.Node.Sandboxes` (struct)
- `E2B.Path.Nodes` (struct)
- `E2B.Path.Sandbox` (struct)
- `E2B.Path.Sandbox.Logs` (struct)
- `E2B.Path.Sandbox.Metrics` (struct)
- `E2B.Path.Sandbox.Network` (struct)
- `E2B.Path.Sandbox.PausedRetention` (struct)
- `E2B.Path.Sandboxes` (struct)
- `E2B.Path.Sandboxes.Metrics` (struct)
- `E2B.Path.Secret` (struct)
- `E2B.Path.Secrets` (struct)
- `E2B.Path.Snapshots` (struct)
- `E2B.Path.Team` (struct)
- `E2B.Path.Team.Metrics` (struct)
- `E2B.Path.Team.Metrics.Max` (struct)
- `E2B.Path.Teams` (struct)
- `E2B.Path.Template` (struct)
- `E2B.Path.Template.Build` (struct)
- `E2B.Path.Template.Build.Logs` (struct)
- `E2B.Path.Template.Build.Status` (struct)
- `E2B.Path.Template.Builds` (struct)
- `E2B.Path.Template.File` (struct)
- `E2B.Path.Template.Files` (struct)
- `E2B.Path.Template.Tag` (struct)
- `E2B.Path.Template.Tag.Assignments` (struct)
- `E2B.Path.Template.Tags` (struct)
- `E2B.Path.Template.Tags.Count` (struct)
- `E2B.Path.Template.Tags.Exists` (struct)
- `E2B.Path.Template.Tags.Groups` (struct)
- `E2B.Path.Templates` (struct)
- `E2B.Path.Templates.Alias` (struct)
- `E2B.Path.Templates.Aliases` (struct)
- `E2B.Path.Templates.Tags` (struct)
- `E2B.Path.Unstable` (struct)
- `E2B.Path.Unstable.Admin` (struct)
- `E2B.Path.Unstable.Admin.Cluster` (struct)
- `E2B.Path.Unstable.Admin.Cluster.Teams` (struct)
- `E2B.Path.Unstable.Admin.Clusters` (struct)
- `E2B.Path.Unstable.Admin.Clusters.TeamCounts` (struct)
- `E2B.Path.Unstable.Admin.Sandbox` (struct)
- `E2B.Path.Unstable.Admin.Sandbox.Builds` (struct)
- `E2B.Path.Unstable.Admin.Sandbox.Builds.Restore` (struct)
- `E2B.Path.Unstable.Admin.Sandbox.Overview` (struct)
- `E2B.Path.Unstable.Admin.Sandboxes` (struct)
- `E2B.Path.Unstable.Admin.Team` (struct)
- `E2B.Path.Unstable.Admin.Team.Ban` (struct)
- `E2B.Path.Unstable.Admin.Team.SchedulingLabels` (struct)
- `E2B.Path.Unstable.Admin.Teams` (struct)
- `E2B.Path.Unstable.Admin.Teams.Bans` (struct)
- `E2B.Path.Unstable.Admin.Teams.Query` (struct)
- `E2B.Path.Unstable.Admin.Templates` (struct)
- `E2B.Path.Unstable.Admin.Templates.Alias` (struct)
- `E2B.Path.Unstable.Admin.Templates.Aliases` (struct)
- `E2B.Path.Unstable.Admin.Templates.Aliases.Resolve` (struct)
- `E2B.Path.Unstable.Admin.Templates.Defaults` (struct)
- `E2B.Path.Unstable.Admin.Templates.Lookup` (struct)
- `E2B.Path.Unstable.Admin.Templates.Template` (struct)
- `E2B.Path.Unstable.Build` (struct)
- `E2B.Path.Unstable.Builds` (struct)
- `E2B.Path.Unstable.Builds.Statuses` (struct)
- `E2B.Path.Unstable.Management` (struct)
- `E2B.Path.Unstable.Management.Cluster` (struct)
- `E2B.Path.Unstable.Management.Cluster.Deletion` (struct)
- `E2B.Path.Unstable.Management.Cluster.DestroyReadiness` (struct)
- `E2B.Path.Unstable.Management.Cluster.Projects` (struct)
- `E2B.Path.Unstable.Management.Cluster.Registration` (struct)
- `E2B.Path.Unstable.Management.Clusters` (struct)
- `E2B.Path.Unstable.Management.Project` (struct)
- `E2B.Path.Unstable.Management.Project.Ban` (struct)
- `E2B.Path.Unstable.Management.Project.Block` (struct)
- `E2B.Path.Unstable.Management.Project.Limits` (struct)
- `E2B.Path.Unstable.Management.Project.Member` (struct)
- `E2B.Path.Unstable.Management.Project.Members` (struct)
- `E2B.Path.Unstable.Management.Project.Settings` (struct)
- `E2B.Path.Unstable.Management.Projects` (struct)
- `E2B.Path.Unstable.Management.Telemetry` (struct)
- `E2B.Path.Unstable.Management.Telemetry.Names` (struct)
- `E2B.Path.Unstable.Sandbox` (struct)
- `E2B.Path.Unstable.Sandbox.Record` (struct)
- `E2B.Path.Unstable.Sandboxes` (struct)
- `E2B.Path.Unstable.Team` (struct)
- `E2B.Path.Unstable.Team.Limits` (struct)
- `E2B.Path.Unstable.Team.Status` (struct)
- `E2B.Path.Unstable.Teams` (struct)
- `E2B.Path.Unstable.Templates` (struct)
- `E2B.Path.Unstable.Templates.Search` (struct)
- `E2B.Path.V2` (struct)
- `E2B.Path.V2.Sandbox` (struct)
- `E2B.Path.V2.Sandbox.Logs` (struct)
- `E2B.Path.V2.Sandboxes` (struct)
- `E2B.Path.V2.Template` (struct)
- `E2B.Path.V2.Template.Build` (struct)
- `E2B.Path.V2.Template.Builds` (struct)
- `E2B.Path.V2.Templates` (struct)
- `E2B.Path.V3` (struct)
- `E2B.Path.V3.Templates` (struct)
- `E2B.Path.Volume` (struct)
- `E2B.Path.Volumecontent` (struct)
- `E2B.Path.VolumecontentStep` (struct)
- `E2B.Path.VolumecontentStep.Dir` (struct)
- `E2B.Path.VolumecontentStep.File` (struct)
- `E2B.Path.VolumecontentStep.Path` (struct)
- `E2B.Path.Volumes` (struct)
- `E2B.Team` (struct)
- `E2B.Token` (struct)
- `E2BContracts` (enum)
- `E2BContracts.API` (struct)
- `E2BContracts.API.Admin` (struct)
- `E2BContracts.API.Admin.Interface` (protocol)
- `E2BContracts.API.Admin.Sandboxes` (struct)
- `E2BContracts.API.Admin.Sandboxes.Interface` (protocol)
- `E2BContracts.API.Admin.Sandboxes.RunningCounts` (struct)
- `E2BContracts.API.Admin.Sandboxes.RunningCounts.Interface` (protocol)
- `E2BContracts.API.Admin.Teams` (struct)
- `E2BContracts.API.Admin.Teams.ApiKeys` (struct)
- `E2BContracts.API.Admin.Teams.ApiKeys.Interface` (protocol)
- `E2BContracts.API.Admin.Teams.ApiKeys.Request` (enum)
- `E2BContracts.API.Admin.Teams.ApiKeys.Request.Create` (struct)
- `E2BContracts.API.Admin.Teams.Builds` (struct)
- `E2BContracts.API.Admin.Teams.Builds.Cancel` (struct)
- `E2BContracts.API.Admin.Teams.Builds.Cancel.Interface` (protocol)
- `E2BContracts.API.Admin.Teams.Builds.Interface` (protocol)
- `E2BContracts.API.Admin.Teams.Interface` (protocol)
- `E2BContracts.API.Admin.Teams.Sandboxes` (struct)
- `E2BContracts.API.Admin.Teams.Sandboxes.Interface` (protocol)
- `E2BContracts.API.Admin.Teams.Sandboxes.Kill` (struct)
- `E2BContracts.API.Admin.Teams.Sandboxes.Kill.Interface` (protocol)
- `E2BContracts.API.ApiKeys` (struct)
- `E2BContracts.API.ApiKeys.Interface` (protocol)
- `E2BContracts.API.ApiKeys.Request` (enum)
- `E2BContracts.API.ApiKeys.Request.Create` (struct)
- `E2BContracts.API.ApiKeys.Request.Update` (struct)
- `E2BContracts.API.Clusters` (struct)
- `E2BContracts.API.Clusters.Interface` (protocol)
- `E2BContracts.API.Clusters.Rigs` (struct)
- `E2BContracts.API.Clusters.Rigs.Capacity` (struct)
- `E2BContracts.API.Clusters.Rigs.Capacity.Interface` (protocol)
- `E2BContracts.API.Clusters.Rigs.Capacity.Request` (enum)
- `E2BContracts.API.Clusters.Rigs.Capacity.Request.Replace` (struct)
- `E2BContracts.API.Clusters.Rigs.Errors` (struct)
- `E2BContracts.API.Clusters.Rigs.Errors.Interface` (protocol)
- `E2BContracts.API.Clusters.Rigs.Errors.Request` (enum)
- `E2BContracts.API.Clusters.Rigs.Errors.Request.ListQuery` (struct)
- `E2BContracts.API.Clusters.Rigs.Instances` (struct)
- `E2BContracts.API.Clusters.Rigs.Instances.Interface` (protocol)
- `E2BContracts.API.Clusters.Rigs.Instances.Request` (enum)
- `E2BContracts.API.Clusters.Rigs.Instances.Request.DeleteQuery` (struct)
- `E2BContracts.API.Clusters.Rigs.Interface` (protocol)
- `E2BContracts.API.DefaultTemplates` (struct)
- `E2BContracts.API.DefaultTemplates.Interface` (protocol)
- `E2BContracts.API.Events` (struct)
- `E2BContracts.API.Events.Interface` (protocol)
- `E2BContracts.API.Events.Sandboxes` (struct)
- `E2BContracts.API.Events.Sandboxes.Interface` (protocol)
- `E2BContracts.API.Events.Sandboxes.Request` (enum)
- `E2BContracts.API.Events.Sandboxes.Request.ListQuery` (struct)
- `E2BContracts.API.Events.Sandboxes.Request.ListSandboxIdQuery` (struct)
- `E2BContracts.API.Events.Webhooks` (struct)
- `E2BContracts.API.Events.Webhooks.Deliveries` (struct)
- `E2BContracts.API.Events.Webhooks.Deliveries.Interface` (protocol)
- `E2BContracts.API.Events.Webhooks.Deliveries.Request` (enum)
- `E2BContracts.API.Events.Webhooks.Deliveries.Request.ListQuery` (struct)
- `E2BContracts.API.Events.Webhooks.Deliveries.Request.ListQuery.DeliveryStatus` (enum)
- `E2BContracts.API.Events.Webhooks.Interface` (protocol)
- `E2BContracts.API.Events.Webhooks.Request` (enum)
- `E2BContracts.API.Events.Webhooks.Request.Create` (struct)
- `E2BContracts.API.Events.Webhooks.Request.Update` (struct)
- `E2BContracts.API.Events.Webhooks.Stats` (struct)
- `E2BContracts.API.Events.Webhooks.Stats.Interface` (protocol)
- `E2BContracts.API.Events.Webhooks.Stats.Request` (enum)
- `E2BContracts.API.Events.Webhooks.Stats.Request.GetQuery` (struct)
- `E2BContracts.API.Health` (struct)
- `E2BContracts.API.Health.Interface` (protocol)
- `E2BContracts.API.Interface` (protocol)
- `E2BContracts.API.Nodes` (struct)
- `E2BContracts.API.Nodes.Interface` (protocol)
- `E2BContracts.API.Nodes.Request` (enum)
- `E2BContracts.API.Nodes.Request.GetQuery` (struct)
- `E2BContracts.API.Nodes.Request.ListQuery` (struct)
- `E2BContracts.API.Nodes.Request.Update` (struct)
- `E2BContracts.API.Nodes.Request.Update.Status` (enum)
- `E2BContracts.API.Nodes.Sandboxes` (struct)
- `E2BContracts.API.Nodes.Sandboxes.Interface` (protocol)
- `E2BContracts.API.Nodes.Sandboxes.Request` (enum)
- `E2BContracts.API.Nodes.Sandboxes.Request.GetQuery` (struct)
- `E2BContracts.API.Sandboxes` (struct)
- `E2BContracts.API.Sandboxes.Interface` (protocol)
- `E2BContracts.API.Sandboxes.Logs` (struct)
- `E2BContracts.API.Sandboxes.Logs.Interface` (protocol)
- `E2BContracts.API.Sandboxes.Logs.Request` (enum)
- `E2BContracts.API.Sandboxes.Logs.Request.GetQuery` (struct)
- `E2BContracts.API.Sandboxes.Metrics` (struct)
- `E2BContracts.API.Sandboxes.Metrics.Interface` (protocol)
- `E2BContracts.API.Sandboxes.Metrics.Request` (enum)
- `E2BContracts.API.Sandboxes.Metrics.Request.GetQuery` (struct)
- `E2BContracts.API.Sandboxes.Metrics.Request.ListQuery` (struct)
- `E2BContracts.API.Sandboxes.Network` (struct)
- `E2BContracts.API.Sandboxes.Network.Interface` (protocol)
- `E2BContracts.API.Sandboxes.Network.Request` (enum)
- `E2BContracts.API.Sandboxes.Network.Request.Replace` (struct)
- `E2BContracts.API.Sandboxes.Network.Request.Replace.EgressProxy` (struct)
- `E2BContracts.API.Sandboxes.Network.Request.Replace.EgressProxy.Tls` (struct)
- `E2BContracts.API.Sandboxes.PausedRetention` (struct)
- `E2BContracts.API.Sandboxes.PausedRetention.Interface` (protocol)
- `E2BContracts.API.Sandboxes.PausedRetention.Request` (enum)
- `E2BContracts.API.Sandboxes.PausedRetention.Request.Replace` (struct)
- `E2BContracts.API.Sandboxes.Request` (enum)
- `E2BContracts.API.Sandboxes.Request.Connect` (struct)
- `E2BContracts.API.Sandboxes.Request.Create` (struct)
- `E2BContracts.API.Sandboxes.Request.Fork` (struct)
- `E2BContracts.API.Sandboxes.Request.ForkHeaders` (struct)
- `E2BContracts.API.Sandboxes.Request.ForkHeaders.Values` (struct)
- `E2BContracts.API.Sandboxes.Request.ListQuery` (struct)
- `E2BContracts.API.Sandboxes.Request.Pause` (struct)
- `E2BContracts.API.Sandboxes.Request.Refresh` (struct)
- `E2BContracts.API.Sandboxes.Request.Resume` (struct)
- `E2BContracts.API.Sandboxes.Request.Snapshots` (struct)
- `E2BContracts.API.Sandboxes.Request.SnapshotsHeaders` (struct)
- `E2BContracts.API.Sandboxes.Request.SnapshotsHeaders.Values` (struct)
- `E2BContracts.API.Sandboxes.Request.Timeout` (struct)
- `E2BContracts.API.Secrets` (struct)
- `E2BContracts.API.Secrets.Interface` (protocol)
- `E2BContracts.API.Secrets.Reply` (enum)
- `E2BContracts.API.Secrets.Reply.ListHeaders` (struct)
- `E2BContracts.API.Secrets.Reply.ListHeaders.Values` (struct)
- `E2BContracts.API.Secrets.Request` (enum)
- `E2BContracts.API.Secrets.Request.Create` (struct)
- `E2BContracts.API.Secrets.Request.CreateHeaders` (struct)
- `E2BContracts.API.Secrets.Request.CreateHeaders.Values` (struct)
- `E2BContracts.API.Secrets.Request.GetQuery` (struct)
- `E2BContracts.API.Secrets.Request.ListQuery` (struct)
- `E2BContracts.API.Secrets.Request.Update` (struct)
- `E2BContracts.API.Snapshots` (struct)
- `E2BContracts.API.Snapshots.Interface` (protocol)
- `E2BContracts.API.Snapshots.Reply` (enum)
- `E2BContracts.API.Snapshots.Reply.ListHeaders` (struct)
- `E2BContracts.API.Snapshots.Reply.ListHeaders.Values` (struct)
- `E2BContracts.API.Snapshots.Request` (enum)
- `E2BContracts.API.Snapshots.Request.ListQuery` (struct)
- `E2BContracts.API.Teams` (struct)
- `E2BContracts.API.Teams.Interface` (protocol)
- `E2BContracts.API.Teams.Metrics` (struct)
- `E2BContracts.API.Teams.Metrics.Interface` (protocol)
- `E2BContracts.API.Teams.Metrics.Max` (struct)
- `E2BContracts.API.Teams.Metrics.Max.Interface` (protocol)
- `E2BContracts.API.Teams.Metrics.Max.Request` (enum)
- `E2BContracts.API.Teams.Metrics.Max.Request.GetQuery` (struct)
- `E2BContracts.API.Teams.Metrics.Max.Request.GetQuery.Metric` (enum)
- `E2BContracts.API.Teams.Metrics.Request` (enum)
- `E2BContracts.API.Teams.Metrics.Request.ListQuery` (struct)
- `E2BContracts.API.Templates` (struct)
- `E2BContracts.API.Templates.Aliases` (struct)
- `E2BContracts.API.Templates.Aliases.Interface` (protocol)
- `E2BContracts.API.Templates.Builds` (struct)
- `E2BContracts.API.Templates.Builds.Interface` (protocol)
- `E2BContracts.API.Templates.Builds.Logs` (struct)
- `E2BContracts.API.Templates.Builds.Logs.Interface` (protocol)
- `E2BContracts.API.Templates.Builds.Logs.Request` (enum)
- `E2BContracts.API.Templates.Builds.Logs.Request.GetQuery` (struct)
- `E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Direction` (enum)
- `E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Level` (enum)
- `E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Source` (enum)
- `E2BContracts.API.Templates.Builds.Reply` (enum)
- `E2BContracts.API.Templates.Builds.Reply.ListHeaders` (struct)
- `E2BContracts.API.Templates.Builds.Reply.ListHeaders.Values` (struct)
- `E2BContracts.API.Templates.Builds.Request` (enum)
- `E2BContracts.API.Templates.Builds.Request.ListQuery` (struct)
- `E2BContracts.API.Templates.Builds.Request.ListQuery.Statuses` (enum)
- `E2BContracts.API.Templates.Builds.Status` (struct)
- `E2BContracts.API.Templates.Builds.Status.Interface` (protocol)
- `E2BContracts.API.Templates.Builds.Status.Request` (enum)
- `E2BContracts.API.Templates.Builds.Status.Request.GetQuery` (struct)
- `E2BContracts.API.Templates.Builds.Status.Request.GetQuery.Level` (enum)
- `E2BContracts.API.Templates.Files` (struct)
- `E2BContracts.API.Templates.Files.Interface` (protocol)
- `E2BContracts.API.Templates.Interface` (protocol)
- `E2BContracts.API.Templates.Reply` (enum)
- `E2BContracts.API.Templates.Reply.GetHeaders` (struct)
- `E2BContracts.API.Templates.Reply.GetHeaders.Values` (struct)
- `E2BContracts.API.Templates.Request` (enum)
- `E2BContracts.API.Templates.Request.GetQuery` (struct)
- `E2BContracts.API.Templates.Request.ListQuery` (struct)
- `E2BContracts.API.Templates.Request.Update` (struct)
- `E2BContracts.API.Templates.Tags` (struct)
- `E2BContracts.API.Templates.Tags.Assignments` (struct)
- `E2BContracts.API.Templates.Tags.Assignments.Interface` (protocol)
- `E2BContracts.API.Templates.Tags.Assignments.Request` (enum)
- `E2BContracts.API.Templates.Tags.Assignments.Request.ListQuery` (struct)
- `E2BContracts.API.Templates.Tags.Count` (struct)
- `E2BContracts.API.Templates.Tags.Count.Interface` (protocol)
- `E2BContracts.API.Templates.Tags.Exists` (struct)
- `E2BContracts.API.Templates.Tags.Exists.Interface` (protocol)
- `E2BContracts.API.Templates.Tags.Exists.Request` (enum)
- `E2BContracts.API.Templates.Tags.Exists.Request.GetQuery` (struct)
- `E2BContracts.API.Templates.Tags.Groups` (struct)
- `E2BContracts.API.Templates.Tags.Groups.Interface` (protocol)
- `E2BContracts.API.Templates.Tags.Groups.Request` (enum)
- `E2BContracts.API.Templates.Tags.Groups.Request.ListQuery` (struct)
- `E2BContracts.API.Templates.Tags.Groups.Request.ListQuery.Sort` (enum)
- `E2BContracts.API.Templates.Tags.Interface` (protocol)
- `E2BContracts.API.Templates.Tags.Request` (enum)
- `E2BContracts.API.Templates.Tags.Request.Create` (struct)
- `E2BContracts.API.Templates.Tags.Request.CreateHeaders` (struct)
- `E2BContracts.API.Templates.Tags.Request.CreateHeaders.Values` (struct)
- `E2BContracts.API.Templates.Tags.Request.Delete` (struct)
- `E2BContracts.API.Unstable` (struct)
- `E2BContracts.API.Unstable.Admin` (struct)
- `E2BContracts.API.Unstable.Admin.Clusters` (struct)
- `E2BContracts.API.Unstable.Admin.Clusters.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Clusters.TeamCounts` (struct)
- `E2BContracts.API.Unstable.Admin.Clusters.TeamCounts.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Clusters.Teams` (struct)
- `E2BContracts.API.Unstable.Admin.Clusters.Teams.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Clusters.Teams.Request` (enum)
- `E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery` (struct)
- `E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.SortBy` (enum)
- `E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.SortOrder` (enum)
- `E2BContracts.API.Unstable.Admin.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Sandboxes` (struct)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Builds` (struct)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request` (enum)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery` (struct)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.Order` (enum)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.StatusGroup` (enum)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore` (struct)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore.Request` (enum)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore.Request.Create` (struct)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Overview` (struct)
- `E2BContracts.API.Unstable.Admin.Sandboxes.Overview.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Teams` (struct)
- `E2BContracts.API.Unstable.Admin.Teams.Ban` (struct)
- `E2BContracts.API.Unstable.Admin.Teams.Ban.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Teams.Bans` (struct)
- `E2BContracts.API.Unstable.Admin.Teams.Bans.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Teams.Bans.Request` (enum)
- `E2BContracts.API.Unstable.Admin.Teams.Bans.Request.Create` (struct)
- `E2BContracts.API.Unstable.Admin.Teams.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Teams.Query` (struct)
- `E2BContracts.API.Unstable.Admin.Teams.Query.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Teams.Query.Request` (enum)
- `E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create` (struct)
- `E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.SortBy` (enum)
- `E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.SortOrder` (enum)
- `E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels` (struct)
- `E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels.Request` (enum)
- `E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels.Request.Replace` (struct)
- `E2BContracts.API.Unstable.Admin.Templates` (struct)
- `E2BContracts.API.Unstable.Admin.Templates.Aliases` (struct)
- `E2BContracts.API.Unstable.Admin.Templates.Aliases.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Templates.Aliases.Request` (enum)
- `E2BContracts.API.Unstable.Admin.Templates.Aliases.Request.Create` (struct)
- `E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve` (struct)
- `E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve.Request` (enum)
- `E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve.Request.Create` (struct)
- `E2BContracts.API.Unstable.Admin.Templates.Defaults` (struct)
- `E2BContracts.API.Unstable.Admin.Templates.Defaults.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Templates.Defaults.Request` (enum)
- `E2BContracts.API.Unstable.Admin.Templates.Defaults.Request.Create` (struct)
- `E2BContracts.API.Unstable.Admin.Templates.Defaults.Request.Update` (struct)
- `E2BContracts.API.Unstable.Admin.Templates.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Templates.Lookup` (struct)
- `E2BContracts.API.Unstable.Admin.Templates.Lookup.Interface` (protocol)
- `E2BContracts.API.Unstable.Admin.Templates.Lookup.Request` (enum)
- `E2BContracts.API.Unstable.Admin.Templates.Lookup.Request.GetQuery` (struct)
- `E2BContracts.API.Unstable.Builds` (struct)
- `E2BContracts.API.Unstable.Builds.Interface` (protocol)
- `E2BContracts.API.Unstable.Builds.Request` (enum)
- `E2BContracts.API.Unstable.Builds.Request.ListQuery` (struct)
- `E2BContracts.API.Unstable.Builds.Request.ListQuery.Statuses` (enum)
- `E2BContracts.API.Unstable.Builds.Statuses` (struct)
- `E2BContracts.API.Unstable.Builds.Statuses.Interface` (protocol)
- `E2BContracts.API.Unstable.Builds.Statuses.Request` (enum)
- `E2BContracts.API.Unstable.Builds.Statuses.Request.GetQuery` (struct)
- `E2BContracts.API.Unstable.Interface` (protocol)
- `E2BContracts.API.Unstable.Management` (struct)
- `E2BContracts.API.Unstable.Management.Clusters` (struct)
- `E2BContracts.API.Unstable.Management.Clusters.Deletion` (struct)
- `E2BContracts.API.Unstable.Management.Clusters.Deletion.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Clusters.DestroyReadiness` (struct)
- `E2BContracts.API.Unstable.Management.Clusters.DestroyReadiness.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Clusters.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Clusters.Projects` (struct)
- `E2BContracts.API.Unstable.Management.Clusters.Projects.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Clusters.Registration` (struct)
- `E2BContracts.API.Unstable.Management.Clusters.Registration.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Projects` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Ban` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Ban.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Projects.Ban.Request` (enum)
- `E2BContracts.API.Unstable.Management.Projects.Ban.Request.Replace` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Block` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Block.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Projects.Block.Request` (enum)
- `E2BContracts.API.Unstable.Management.Projects.Block.Request.Replace` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Projects.Limits` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Limits.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Projects.Limits.Request` (enum)
- `E2BContracts.API.Unstable.Management.Projects.Limits.Request.Replace` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Members` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Members.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Projects.Members.Request` (enum)
- `E2BContracts.API.Unstable.Management.Projects.Members.Request.Replace` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Members.Request.Replace.Role` (enum)
- `E2BContracts.API.Unstable.Management.Projects.Request` (enum)
- `E2BContracts.API.Unstable.Management.Projects.Request.Replace` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Settings` (struct)
- `E2BContracts.API.Unstable.Management.Projects.Settings.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Projects.Settings.Request` (enum)
- `E2BContracts.API.Unstable.Management.Projects.Settings.Request.Replace` (struct)
- `E2BContracts.API.Unstable.Management.Telemetry` (struct)
- `E2BContracts.API.Unstable.Management.Telemetry.Interface` (protocol)
- `E2BContracts.API.Unstable.Management.Telemetry.Names` (struct)
- `E2BContracts.API.Unstable.Management.Telemetry.Names.Interface` (protocol)
- `E2BContracts.API.Unstable.Sandboxes` (struct)
- `E2BContracts.API.Unstable.Sandboxes.Interface` (protocol)
- `E2BContracts.API.Unstable.Sandboxes.Record` (struct)
- `E2BContracts.API.Unstable.Sandboxes.Record.Interface` (protocol)
- `E2BContracts.API.Unstable.Teams` (struct)
- `E2BContracts.API.Unstable.Teams.Interface` (protocol)
- `E2BContracts.API.Unstable.Teams.Limits` (struct)
- `E2BContracts.API.Unstable.Teams.Limits.Interface` (protocol)
- `E2BContracts.API.Unstable.Teams.Status` (struct)
- `E2BContracts.API.Unstable.Teams.Status.Interface` (protocol)
- `E2BContracts.API.Unstable.Templates` (struct)
- `E2BContracts.API.Unstable.Templates.Interface` (protocol)
- `E2BContracts.API.Unstable.Templates.Search` (struct)
- `E2BContracts.API.Unstable.Templates.Search.Interface` (protocol)
- `E2BContracts.API.Unstable.Templates.Search.Request` (enum)
- `E2BContracts.API.Unstable.Templates.Search.Request.ListQuery` (struct)
- `E2BContracts.API.Unstable.Templates.Search.Request.ListQuery.Sort` (enum)
- `E2BContracts.API.V2` (struct)
- `E2BContracts.API.V2.Interface` (protocol)
- `E2BContracts.API.V2.Sandboxes` (struct)
- `E2BContracts.API.V2.Sandboxes.Interface` (protocol)
- `E2BContracts.API.V2.Sandboxes.Logs` (struct)
- `E2BContracts.API.V2.Sandboxes.Logs.Interface` (protocol)
- `E2BContracts.API.V2.Sandboxes.Logs.Request` (enum)
- `E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery` (struct)
- `E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.Direction` (enum)
- `E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.Level` (enum)
- `E2BContracts.API.V2.Sandboxes.Reply` (enum)
- `E2BContracts.API.V2.Sandboxes.Reply.ListHeaders` (struct)
- `E2BContracts.API.V2.Sandboxes.Reply.ListHeaders.Values` (struct)
- `E2BContracts.API.V2.Sandboxes.Request` (enum)
- `E2BContracts.API.V2.Sandboxes.Request.Connect` (struct)
- `E2BContracts.API.V2.Sandboxes.Request.Create` (struct)
- `E2BContracts.API.V2.Sandboxes.Request.CreateHeaders` (struct)
- `E2BContracts.API.V2.Sandboxes.Request.CreateHeaders.Values` (struct)
- `E2BContracts.API.V2.Sandboxes.Request.ListQuery` (struct)
- `E2BContracts.API.V2.Sandboxes.Request.ListQuery.Order` (enum)
- `E2BContracts.API.V2.Sandboxes.Request.ListQuery.State` (enum)
- `E2BContracts.API.V2.Templates` (struct)
- `E2BContracts.API.V2.Templates.Builds` (struct)
- `E2BContracts.API.V2.Templates.Builds.Interface` (protocol)
- `E2BContracts.API.V2.Templates.Builds.Request` (enum)
- `E2BContracts.API.V2.Templates.Builds.Request.Start` (struct)
- `E2BContracts.API.V2.Templates.Builds.Request.StartHeaders` (struct)
- `E2BContracts.API.V2.Templates.Builds.Request.StartHeaders.Values` (struct)
- `E2BContracts.API.V2.Templates.Interface` (protocol)
- `E2BContracts.API.V2.Templates.Reply` (enum)
- `E2BContracts.API.V2.Templates.Reply.ListHeaders` (struct)
- `E2BContracts.API.V2.Templates.Reply.ListHeaders.Values` (struct)
- `E2BContracts.API.V2.Templates.Request` (enum)
- `E2BContracts.API.V2.Templates.Request.ListQuery` (struct)
- `E2BContracts.API.V2.Templates.Request.Update` (struct)
- `E2BContracts.API.V3` (struct)
- `E2BContracts.API.V3.Interface` (protocol)
- `E2BContracts.API.V3.Templates` (struct)
- `E2BContracts.API.V3.Templates.Interface` (protocol)
- `E2BContracts.API.V3.Templates.Request` (enum)
- `E2BContracts.API.V3.Templates.Request.Create` (struct)
- `E2BContracts.API.V3.Templates.Request.CreateHeaders` (struct)
- `E2BContracts.API.V3.Templates.Request.CreateHeaders.Values` (struct)
- `E2BContracts.API.Volumecontent` (struct)
- `E2BContracts.API.Volumecontent.Dir` (struct)
- `E2BContracts.API.Volumecontent.Dir.Interface` (protocol)
- `E2BContracts.API.Volumecontent.Dir.Request` (enum)
- `E2BContracts.API.Volumecontent.Dir.Request.CreateQuery` (struct)
- `E2BContracts.API.Volumecontent.Dir.Request.ListQuery` (struct)
- `E2BContracts.API.Volumecontent.File` (struct)
- `E2BContracts.API.Volumecontent.File.Interface` (protocol)
- `E2BContracts.API.Volumecontent.File.Request` (enum)
- `E2BContracts.API.Volumecontent.File.Request.GetQuery` (struct)
- `E2BContracts.API.Volumecontent.File.Request.ReplaceQuery` (struct)
- `E2BContracts.API.Volumecontent.Interface` (protocol)
- `E2BContracts.API.Volumecontent.Path` (struct)
- `E2BContracts.API.Volumecontent.Path.Interface` (protocol)
- `E2BContracts.API.Volumecontent.Path.Request` (enum)
- `E2BContracts.API.Volumecontent.Path.Request.DeleteQuery` (struct)
- `E2BContracts.API.Volumecontent.Path.Request.GetQuery` (struct)
- `E2BContracts.API.Volumecontent.Path.Request.Update` (struct)
- `E2BContracts.API.Volumecontent.Path.Request.UpdateQuery` (struct)
- `E2BContracts.API.Volumes` (struct)
- `E2BContracts.API.Volumes.Interface` (protocol)
- `E2BContracts.API.Volumes.Request` (enum)
- `E2BContracts.API.Volumes.Request.Create` (struct)

### E2B_Test_Support

- `E2BContracts.API.Laws` (enum)

### E2B_Types

- `E2B` (enum)
- `E2B.AWSRegistry` (struct)
- `E2B.AWSRegistry.TypeValue` (enum)
- `E2B.AdminBuildCancelResult` (struct)
- `E2B.AdminDefaultTemplate` (struct)
- `E2B.AdminResolvedTemplateAlias` (struct)
- `E2B.AdminSandbox` (struct)
- `E2B.AdminSandbox.State` (enum)
- `E2B.AdminSandboxBuild` (struct)
- `E2B.AdminSandboxBuild.StatusGroup` (enum)
- `E2B.AdminSandboxBuildList` (struct)
- `E2B.AdminSandboxBuildRestoreResult` (struct)
- `E2B.AdminSandboxKillResult` (struct)
- `E2B.AdminSandboxOverview` (struct)
- `E2B.AdminSandboxOverview.LastPause` (struct)
- `E2B.AdminSandboxOverview.LastPause.AutoPauseKind` (enum)
- `E2B.AdminSandboxOverview.LastPause.Kind` (enum)
- `E2B.AdminSandboxOverview.LatestBuild` (struct)
- `E2B.AdminSandboxOverviewTeam` (struct)
- `E2B.AdminTeam` (struct)
- `E2B.AdminTeamBanFailure` (struct)
- `E2B.AdminTeamBanResult` (struct)
- `E2B.AdminTeamList` (struct)
- `E2B.AdminTeamListItem` (struct)
- `E2B.AdminTeamSchedulingLabels` (struct)
- `E2B.AdminTeamsBanResult` (struct)
- `E2B.AdminTemplateAlias` (struct)
- `E2B.AdminTemplateAliasDeleted` (struct)
- `E2B.AdminTemplateAliasResolution` (struct)
- `E2B.AdminTemplateAliasResolution.Naked` (struct)
- `E2B.AdminTemplateAliasResolution.Namespaced` (struct)
- `E2B.AdminTemplateAliasResolveResponse` (struct)
- `E2B.AdminTemplateLookup` (struct)
- `E2B.AdminTemplateTeam` (struct)
- `E2B.Alternatives` (struct)
- `E2B.Alternatives.Buffer` (typealias)
- `E2B.Alternatives.Failure` (typealias)
- `E2B.Alternatives.Input` (typealias)
- `E2B.AssignedTemplateTags` (struct)
- `E2B.BuildInfo` (struct)
- `E2B.BuildInfo.Status` (enum)
- `E2B.BuildLogEntry` (struct)
- `E2B.BuildLogEntry.Level` (enum)
- `E2B.BuildStatusItem` (struct)
- `E2B.BuildStatusItem.Status` (enum)
- `E2B.BuildStatusReason` (struct)
- `E2B.BuildsListResponse` (struct)
- `E2B.BuildsStatusesResponse` (struct)
- `E2B.ClusterTeamCount` (struct)
- `E2B.ClusterTeamCountList` (struct)
- `E2B.ClusterTeamListItem` (struct)
- `E2B.ClusterTeamListResponse` (struct)
- `E2B.CreatedTeamAPIKey` (struct)
- `E2B.CreatedTeamAPIKey.CreatedBy` (struct)
- `E2B.DiskMetrics` (struct)
- `E2B.Error` (struct)
- `E2B.Failure` (enum)
- `E2B.Failure.Explanation` (struct)
- `E2B.Failure.Refusal` (struct)
- `E2B.Failure.Refusal.Body` (typealias)
- `E2B.Failure.Refusal.Buffer` (typealias)
- `E2B.Failure.Refusal.Failure` (typealias)
- `E2B.Failure.Refusal.Input` (typealias)
- `E2B.Failure.Refusal.Output` (typealias)
- `E2B.FromImageRegistry` (enum)
- `E2B.GCPRegistry` (struct)
- `E2B.GCPRegistry.TypeValue` (enum)
- `E2B.GeneralRegistry` (struct)
- `E2B.GeneralRegistry.TypeValue` (enum)
- `E2B.IdentifierMaskingDetails` (struct)
- `E2B.ListedBuild` (struct)
- `E2B.ListedBuild.Status` (enum)
- `E2B.ListedSandbox` (struct)
- `E2B.ListedSandbox.State` (enum)
- `E2B.MachineInfo` (struct)
- `E2B.ManagementClusterProjects` (struct)
- `E2B.ManagementProject` (struct)
- `E2B.ManagementProjectMemberIdentity` (struct)
- `E2B.MaxTeamMetric` (struct)
- `E2B.Node` (struct)
- `E2B.Node.Status` (enum)
- `E2B.NodeDetail` (struct)
- `E2B.NodeDetail.Status` (enum)
- `E2B.NodeMetrics` (struct)
- `E2B.NodeSandbox` (struct)
- `E2B.NodeSandboxes` (struct)
- `E2B.ProjectSettings` (struct)
- `E2B.Rig` (struct)
- `E2B.RigError` (struct)
- `E2B.RigInstance` (struct)
- `E2B.Sandbox` (struct)
- `E2B.SandboxAutoResumeConfig` (struct)
- `E2B.SandboxDetail` (struct)
- `E2B.SandboxDetail.PauseMode` (enum)
- `E2B.SandboxDetail.State` (enum)
- `E2B.SandboxEvent` (struct)
- `E2B.SandboxForkResult` (struct)
- `E2B.SandboxIam` (struct)
- `E2B.SandboxIamToken` (struct)
- `E2B.SandboxLifecycle` (struct)
- `E2B.SandboxLifecycle.OnTimeout` (enum)
- `E2B.SandboxLog` (struct)
- `E2B.SandboxLogEntry` (struct)
- `E2B.SandboxLogEntry.Level` (enum)
- `E2B.SandboxLogs` (struct)
- `E2B.SandboxLogsV2Response` (struct)
- `E2B.SandboxMetric` (struct)
- `E2B.SandboxNetworkConfig` (struct)
- `E2B.SandboxNetworkConfig.EgressProxy` (struct)
- `E2B.SandboxNetworkConfig.EgressProxy.Tls` (struct)
- `E2B.SandboxNetworkRule` (struct)
- `E2B.SandboxNetworkTransform` (struct)
- `E2B.SandboxRecord` (struct)
- `E2B.SandboxSettings` (struct)
- `E2B.SandboxVolumeMount` (struct)
- `E2B.SandboxesWithMetrics` (struct)
- `E2B.Secret` (struct)
- `E2B.SnapshotInfo` (struct)
- `E2B.TeamAPIKey` (struct)
- `E2B.TeamAPIKey.CreatedBy` (struct)
- `E2B.TeamLimits` (struct)
- `E2B.TeamLimitsResponse` (struct)
- `E2B.TeamMetric` (struct)
- `E2B.TeamStatusResponse` (struct)
- `E2B.TelemetryClusterName` (struct)
- `E2B.TelemetryNames` (struct)
- `E2B.TelemetryTeamName` (struct)
- `E2B.Template` (struct)
- `E2B.Template.BuildStatus` (enum)
- `E2B.Template.CreatedBy` (struct)
- `E2B.TemplateAliasResponse` (struct)
- `E2B.TemplateBuild` (struct)
- `E2B.TemplateBuild.Status` (enum)
- `E2B.TemplateBuildFileUpload` (struct)
- `E2B.TemplateBuildInfo` (struct)
- `E2B.TemplateBuildInfo.Status` (enum)
- `E2B.TemplateBuildLogsResponse` (struct)
- `E2B.TemplateBuildWithTags` (struct)
- `E2B.TemplateBuildWithTags.Status` (enum)
- `E2B.TemplateRequestResponseV3` (struct)
- `E2B.TemplateSearchResponse` (struct)
- `E2B.TemplateStep` (struct)
- `E2B.TemplateTag` (struct)
- `E2B.TemplateTagAssignment` (struct)
- `E2B.TemplateTagAssignmentsResponse` (struct)
- `E2B.TemplateTagExistsResponse` (struct)
- `E2B.TemplateTagGroup` (struct)
- `E2B.TemplateTagGroupsResponse` (struct)
- `E2B.TemplateTagsCountResponse` (struct)
- `E2B.TemplateUpdateResponse` (struct)
- `E2B.TemplateV2` (struct)
- `E2B.TemplateV2.BuildStatus` (enum)
- `E2B.TemplateV2.CreatedBy` (struct)
- `E2B.TemplateWithBuilds` (struct)
- `E2B.TemplateWithBuilds.BuildStatus` (enum)
- `E2B.TemplateWithBuilds.CreatedBy` (struct)
- `E2B.Volume` (struct)
- `E2B.VolumeAndToken` (struct)
- `E2B.VolumeEntryStat` (struct)
- `E2B.VolumeEntryStat.TypeValue` (enum)
- `E2B.WebhookCreation` (struct)
- `E2B.WebhookDeliveriesListPayload` (struct)
- `E2B.WebhookDelivery` (struct)
- `E2B.WebhookDelivery.ErrorClass` (enum)
- `E2B.WebhookDelivery.Status` (enum)
- `E2B.WebhookDeliveryDurationStats` (struct)
- `E2B.WebhookDeliveryGroup` (struct)
- `E2B.WebhookDeliveryStats` (struct)
- `E2B.WebhookDeliveryStatsBucket` (struct)
- `E2B.WebhookDetail` (struct)

## Operations

### `E2BContracts.API.Admin.Sandboxes`

- `get(sandboxId:)`: `GET /admin/sandboxes/{sandboxId}`

### `E2BContracts.API.Admin.Sandboxes.RunningCounts`

- `get()`: `GET /admin/sandboxes/running-counts`

### `E2BContracts.API.Admin.Teams.ApiKeys`

- `list(teamId:)`: `GET /admin/teams/{teamId}/api-keys`
- `create(teamId:_:)`: `POST /admin/teams/{teamId}/api-keys`
- `delete(teamId:apiKeyId:)`: `DELETE /admin/teams/{teamId}/api-keys/{apiKeyId}`

### `E2BContracts.API.Admin.Teams.Builds.Cancel`

- `create(teamId:)`: `POST /admin/teams/{teamId}/builds/cancel`

### `E2BContracts.API.Admin.Teams.Sandboxes.Kill`

- `create(teamId:)`: `POST /admin/teams/{teamId}/sandboxes/kill`

### `E2BContracts.API.ApiKeys`

- `list()`: `GET /api-keys`
- `create(_:)`: `POST /api-keys`
- `update(apiKeyId:_:)`: `PATCH /api-keys/{apiKeyId}`
- `delete(apiKeyId:)`: `DELETE /api-keys/{apiKeyId}`

### `E2BContracts.API.Clusters.Rigs`

- `list(clusterId:)`: `GET /clusters/{clusterId}/rigs`

### `E2BContracts.API.Clusters.Rigs.Capacity`

- `replace(clusterId:rigId:_:)`: `PUT /clusters/{clusterId}/rigs/{rigId}/capacity`

### `E2BContracts.API.Clusters.Rigs.Errors`

- `list(clusterId:rigId:_:)`: `GET /clusters/{clusterId}/rigs/{rigId}/errors`

### `E2BContracts.API.Clusters.Rigs.Instances`

- `delete(clusterId:instanceId:_:)`: `DELETE /clusters/{clusterId}/rigs/instances/{instanceId}`
- `list(clusterId:rigId:)`: `GET /clusters/{clusterId}/rigs/{rigId}/instances`

### `E2BContracts.API.DefaultTemplates`

- `list()`: `GET /default-templates`

### `E2BContracts.API.Events.Sandboxes`

- `list(sandboxId:_:)`: `GET /events/sandboxes/{sandboxId}`
- `list(_:)`: `GET /events/sandboxes`

### `E2BContracts.API.Events.Webhooks`

- `list()`: `GET /events/webhooks`
- `create(_:)`: `POST /events/webhooks`
- `get(webhookId:)`: `GET /events/webhooks/{webhookId}`
- `update(webhookId:_:)`: `PATCH /events/webhooks/{webhookId}`
- `delete(webhookId:)`: `DELETE /events/webhooks/{webhookId}`

### `E2BContracts.API.Events.Webhooks.Deliveries`

- `list(webhookId:_:)`: `GET /events/webhooks/{webhookId}/deliveries`

### `E2BContracts.API.Events.Webhooks.Stats`

- `get(webhookId:_:)`: `GET /events/webhooks/{webhookId}/stats`

### `E2BContracts.API.Health`

- `get()`: `GET /health`

### `E2BContracts.API.Nodes`

- `list(_:)`: `GET /nodes`
- `get(nodeId:_:)`: `GET /nodes/{nodeId}`
- `update(nodeId:_:)`: `POST /nodes/{nodeId}`

### `E2BContracts.API.Nodes.Sandboxes`

- `get(nodeId:_:)`: `GET /nodes/{nodeId}/sandboxes`

### `E2BContracts.API.Sandboxes`

- `list(_:)`: `GET /sandboxes`
- `create(_:)`: `POST /sandboxes`
- `get(sandboxId:)`: `GET /sandboxes/{sandboxId}`
- `delete(sandboxId:)`: `DELETE /sandboxes/{sandboxId}`
- `pause(sandboxId:_:)`: `POST /sandboxes/{sandboxId}/pause`
- `resume(sandboxId:_:)`: `POST /sandboxes/{sandboxId}/resume`
- `fork(sandboxId:_:_:)`: `POST /sandboxes/{sandboxId}/fork`
- `connect(sandboxId:_:)`: `POST /sandboxes/{sandboxId}/connect`
- `timeout(sandboxId:_:)`: `POST /sandboxes/{sandboxId}/timeout`
- `refresh(sandboxId:_:)`: `POST /sandboxes/{sandboxId}/refreshes`
- `snapshots(sandboxId:_:_:)`: `POST /sandboxes/{sandboxId}/snapshots`

### `E2BContracts.API.Sandboxes.Logs`

- `get(sandboxId:_:)`: `GET /sandboxes/{sandboxId}/logs`

### `E2BContracts.API.Sandboxes.Metrics`

- `get(_:)`: `GET /sandboxes/metrics`
- `list(sandboxId:_:)`: `GET /sandboxes/{sandboxId}/metrics`

### `E2BContracts.API.Sandboxes.Network`

- `replace(sandboxId:_:)`: `PUT /sandboxes/{sandboxId}/network`

### `E2BContracts.API.Sandboxes.PausedRetention`

- `replace(sandboxId:_:)`: `PUT /sandboxes/{sandboxId}/paused-retention`

### `E2BContracts.API.Secrets`

- `list(_:)`: `GET /secrets`
- `create(_:_:)`: `POST /secrets`
- `get(secretId:_:)`: `GET /secrets/{secretId}`
- `update(secretId:_:)`: `POST /secrets/{secretId}`
- `delete(secretId:)`: `DELETE /secrets/{secretId}`

### `E2BContracts.API.Snapshots`

- `list(_:)`: `GET /snapshots`

### `E2BContracts.API.Teams.Metrics`

- `list(teamId:_:)`: `GET /teams/{teamId}/metrics`

### `E2BContracts.API.Teams.Metrics.Max`

- `get(teamId:_:)`: `GET /teams/{teamId}/metrics/max`

### `E2BContracts.API.Templates`

- `list(_:)`: `GET /templates`
- `get(templateId:_:)`: `GET /templates/{templateId}`
- `update(templateId:_:)`: `PATCH /templates/{templateId}`
- `delete(templateId:)`: `DELETE /templates/{templateId}`

### `E2BContracts.API.Templates.Aliases`

- `get(alias:)`: `GET /templates/aliases/{alias}`

### `E2BContracts.API.Templates.Builds`

- `list(templateId:_:)`: `GET /templates/{templateId}/builds`

### `E2BContracts.API.Templates.Builds.Logs`

- `get(templateId:buildId:_:)`: `GET /templates/{templateId}/builds/{buildId}/logs`

### `E2BContracts.API.Templates.Builds.Status`

- `get(templateId:buildId:_:)`: `GET /templates/{templateId}/builds/{buildId}/status`

### `E2BContracts.API.Templates.Files`

- `get(templateId:hash:)`: `GET /templates/{templateId}/files/{hash}`

### `E2BContracts.API.Templates.Tags`

- `create(_:_:)`: `POST /templates/tags`
- `delete(_:)`: `DELETE /templates/tags`
- `list(templateId:)`: `GET /templates/{templateId}/tags`

### `E2BContracts.API.Templates.Tags.Assignments`

- `list(templateId:tag:_:)`: `GET /templates/{templateId}/tags/{tag}/assignments`

### `E2BContracts.API.Templates.Tags.Count`

- `get(templateId:)`: `GET /templates/{templateId}/tags/count`

### `E2BContracts.API.Templates.Tags.Exists`

- `get(templateId:_:)`: `GET /templates/{templateId}/tags/exists`

### `E2BContracts.API.Templates.Tags.Groups`

- `list(templateId:_:)`: `GET /templates/{templateId}/tags/groups`

### `E2BContracts.API.Unstable.Admin.Clusters.TeamCounts`

- `get()`: `GET /unstable/admin/clusters/team-counts`

### `E2BContracts.API.Unstable.Admin.Clusters.Teams`

- `list(clusterId:_:)`: `GET /unstable/admin/clusters/{clusterId}/teams`

### `E2BContracts.API.Unstable.Admin.Sandboxes.Builds`

- `list(sandboxId:_:)`: `GET /unstable/admin/sandboxes/{sandboxId}/builds`

### `E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore`

- `create(sandboxId:_:)`: `POST /unstable/admin/sandboxes/{sandboxId}/builds/restore`

### `E2BContracts.API.Unstable.Admin.Sandboxes.Overview`

- `get(sandboxId:)`: `GET /unstable/admin/sandboxes/{sandboxId}/overview`

### `E2BContracts.API.Unstable.Admin.Teams`

- `get(teamId:)`: `GET /unstable/admin/teams/{teamId}`

### `E2BContracts.API.Unstable.Admin.Teams.Ban`

- `replace(teamId:)`: `PUT /unstable/admin/teams/{teamId}/ban`
- `delete(teamId:)`: `DELETE /unstable/admin/teams/{teamId}/ban`

### `E2BContracts.API.Unstable.Admin.Teams.Bans`

- `create(_:)`: `POST /unstable/admin/teams/bans`

### `E2BContracts.API.Unstable.Admin.Teams.Query`

- `create(_:)`: `POST /unstable/admin/teams/query`

### `E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels`

- `replace(teamId:_:)`: `PUT /unstable/admin/teams/{teamId}/scheduling-labels`

### `E2BContracts.API.Unstable.Admin.Templates.Aliases`

- `create(_:)`: `POST /unstable/admin/templates/aliases`
- `delete(aliasId:)`: `DELETE /unstable/admin/templates/aliases/{aliasId}`

### `E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve`

- `create(_:)`: `POST /unstable/admin/templates/aliases/resolve`

### `E2BContracts.API.Unstable.Admin.Templates.Defaults`

- `create(_:)`: `POST /unstable/admin/templates/defaults`
- `update(templateId:_:)`: `PATCH /unstable/admin/templates/defaults/{templateId}`
- `delete(templateId:)`: `DELETE /unstable/admin/templates/defaults/{templateId}`

### `E2BContracts.API.Unstable.Admin.Templates.Lookup`

- `get(_:)`: `GET /unstable/admin/templates/lookup`

### `E2BContracts.API.Unstable.Builds`

- `list(_:)`: `GET /unstable/builds`
- `get(buildId:)`: `GET /unstable/builds/{buildId}`

### `E2BContracts.API.Unstable.Builds.Statuses`

- `get(_:)`: `GET /unstable/builds/statuses`

### `E2BContracts.API.Unstable.Management.Clusters`

- `delete(clusterId:)`: `DELETE /unstable/management/clusters/{clusterId}`

### `E2BContracts.API.Unstable.Management.Clusters.Deletion`

- `replace(clusterId:)`: `PUT /unstable/management/clusters/{clusterId}/deletion`

### `E2BContracts.API.Unstable.Management.Clusters.DestroyReadiness`

- `get(clusterId:)`: `GET /unstable/management/clusters/{clusterId}/destroy-readiness`

### `E2BContracts.API.Unstable.Management.Clusters.Projects`

- `get(clusterId:)`: `GET /unstable/management/clusters/{clusterId}/projects`

### `E2BContracts.API.Unstable.Management.Clusters.Registration`

- `delete(clusterId:)`: `DELETE /unstable/management/clusters/{clusterId}/registration`

### `E2BContracts.API.Unstable.Management.Projects`

- `replace(projectId:_:)`: `PUT /unstable/management/projects/{projectId}`
- `delete(projectId:)`: `DELETE /unstable/management/projects/{projectId}`

### `E2BContracts.API.Unstable.Management.Projects.Ban`

- `replace(projectId:_:)`: `PUT /unstable/management/projects/{projectId}/ban`

### `E2BContracts.API.Unstable.Management.Projects.Block`

- `replace(projectId:_:)`: `PUT /unstable/management/projects/{projectId}/block`

### `E2BContracts.API.Unstable.Management.Projects.Limits`

- `replace(projectId:_:)`: `PUT /unstable/management/projects/{projectId}/limits`

### `E2BContracts.API.Unstable.Management.Projects.Members`

- `replace(projectId:userId:_:)`: `PUT /unstable/management/projects/{projectId}/members/{userId}`

### `E2BContracts.API.Unstable.Management.Projects.Settings`

- `replace(projectId:_:)`: `PUT /unstable/management/projects/{projectId}/settings`

### `E2BContracts.API.Unstable.Management.Telemetry.Names`

- `get()`: `GET /unstable/management/telemetry/names`

### `E2BContracts.API.Unstable.Sandboxes.Record`

- `get(sandboxId:)`: `GET /unstable/sandboxes/{sandboxId}/record`

### `E2BContracts.API.Unstable.Teams.Limits`

- `get(teamId:)`: `GET /unstable/teams/{teamId}/limits`

### `E2BContracts.API.Unstable.Teams.Status`

- `get(teamId:)`: `GET /unstable/teams/{teamId}/status`

### `E2BContracts.API.Unstable.Templates.Search`

- `list(_:)`: `GET /unstable/templates/search`

### `E2BContracts.API.V2.Sandboxes`

- `list(_:)`: `GET /v2/sandboxes`
- `create(_:_:)`: `POST /v2/sandboxes`
- `connect(sandboxId:_:)`: `POST /v2/sandboxes/{sandboxId}/connect`

### `E2BContracts.API.V2.Sandboxes.Logs`

- `get(sandboxId:_:)`: `GET /v2/sandboxes/{sandboxId}/logs`

### `E2BContracts.API.V2.Templates`

- `list(_:)`: `GET /v2/templates`
- `get(templateId:)`: `GET /v2/templates/{templateId}`
- `update(templateId:_:)`: `PATCH /v2/templates/{templateId}`

### `E2BContracts.API.V2.Templates.Builds`

- `start(templateId:buildId:_:_:)`: `POST /v2/templates/{templateId}/builds/{buildId}`

### `E2BContracts.API.V3.Templates`

- `create(_:_:)`: `POST /v3/templates`

### `E2BContracts.API.Volumecontent.Dir`

- `list(volumeId:_:)`: `GET /volumecontent/{volumeId}/dir`
- `create(volumeId:_:)`: `POST /volumecontent/{volumeId}/dir`

### `E2BContracts.API.Volumecontent.File`

- `get(volumeId:_:)`: `GET /volumecontent/{volumeId}/file`
- `replace(volumeId:_:_:)`: `PUT /volumecontent/{volumeId}/file`

### `E2BContracts.API.Volumecontent.Path`

- `get(volumeId:_:)`: `GET /volumecontent/{volumeId}/path`
- `update(volumeId:_:_:)`: `PATCH /volumecontent/{volumeId}/path`
- `delete(volumeId:_:)`: `DELETE /volumecontent/{volumeId}/path`

### `E2BContracts.API.Volumes`

- `list()`: `GET /volumes`
- `create(_:)`: `POST /volumes`
- `get(volumeId:)`: `GET /volumes/{volumeId}`
- `delete(volumeId:)`: `DELETE /volumes/{volumeId}`

## Laws

- `E2B.API.Laws.reads(_:)`

## Left out

- The API of E2B's dashboard (`openapi-workspace.yml`: workspaces, billing, single sign-on), which its command line calls with a signed-in user.
- The API inside a sandbox (`envd`: processes and files), which stands on each sandbox's own host.
- Admin calls need the header `X-Admin-Token`, which the client of this package does not set: set it on the client you give it.
- Waiting for a build, keeping a sandbox alive and reading a list page after page: each call is made once.

## Notice

`Tests/Fixtures/openapi.yaml` and `volumecontent.yaml` are E2B's own descriptions, 122 and 7 operations, copied unchanged from [e2b-dev/E2B](https://github.com/e2b-dev/E2B/tree/3b5bddd7d9c47439c782a8e32d32eaf6b977c5d4/spec). They keep their own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, Copyright 2023 FoundryLabs, Inc.; the licences of this package cover only what we add. This package is independent of E2B, which neither makes nor endorses it.
