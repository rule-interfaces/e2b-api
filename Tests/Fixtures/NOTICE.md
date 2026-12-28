# Notice

`openapi.yaml` and `volumecontent.yaml` in this folder are E2B's own descriptions of its API, copied from
https://github.com/e2b-dev/E2B at commit `3b5bddd7d9c47439c782a8e32d32eaf6b977c5d4` (committed 23 December 2026),
where they are `spec/openapi.yml` and `spec/openapi-volumecontent.yml`. They were copied on 28 December 2026; it was
then the newest commit there. They are licensed under the Apache License 2.0, Copyright 2023 FoundryLabs, Inc., the
text of which is in `LICENSE`, unchanged from that commit. That commit holds no notice file.

The files were not changed: each is byte-identical to the one at that commit.

## What the generator reads besides

The generator reads the descriptions joined, with what `profile.json` states:

- the volume description's `Error`, whose `code` is a word and not a number, is named `VolumeError`;
- seven calls that give a page are named `list` (`x-lists`);
- the calls that refresh a sandbox and start a build, and the steps of the chain, have the names of the profile.
