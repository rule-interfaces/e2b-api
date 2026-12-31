# Notice

`openapi.yaml` and `volumecontent.yaml` in this folder are E2B's own descriptions of its API, copied unchanged from
https://github.com/e2b-dev/E2B, where they are `spec/openapi.yml` and `spec/openapi-volumecontent.yml` on `main`.
The weekly update (`.github/workflows/update.yml`) copies them again, from the
addresses in `source.json`, so the history of each file says when its copy was made.
They are licensed under the Apache License 2.0, Copyright 2023 FoundryLabs, Inc., the text of which is in `LICENSE`,
unchanged from there; the update stops when that text changes. The repository held no notice file when the package joined.

## What the generator reads besides

The generator reads the descriptions joined, with what `profile.json` states:

- the volume description's `Error`, whose `code` is a word and not a number, is named `VolumeError`;
- seven calls that give a page are named `list` (`x-lists`);
- the calls that refresh a sandbox and start a build, and the steps of the chain, have the names of the profile.
