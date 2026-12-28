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

`swift run --traits Generator "E2B Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing. The content of a volume takes that volume's own token: make its client with `E2B.client(at:token:over:)`.
