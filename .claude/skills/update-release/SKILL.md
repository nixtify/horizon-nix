---
name: update-release
description: Pin new Horizon releases or refresh nixpkgs. Use for anything about versions, hashes, signatures, releases.json, scripts/update.py or the update workflows.
---

# Update the pins

Needs Python 3 and OpenSSL 3 (`nix develop` provides both).

```bash
python3 scripts/update.py            # verify and pin the newest releases
python3 scripts/update.py --check    # exit 1 when stale or unpinned
python3 scripts/update.py --verify   # verify the existing pins again
```

Then follow the `validate` skill.

## Rules

- `scripts/update.py` is the only writer of `releases.json`. Never edit hashes by hand.
- Hashes come from the release's `SHA256SUMS`, after its Ed25519 signature matched `RELEASE_KEYS`. The archives are not downloaded.
- Never commit pins made with `--no-verify`.
- If Horizon rotates its key, stop. Review `crates/horizon-release-sign/release-keys.txt` upstream, then change `RELEASE_KEYS` and `NOTICE.md` together.

## Automation

- `update-upstream.yml` runs daily at 02:07 UTC, changes only `releases.json`, and pushes to `main` after all checks pass.
- `update-nixpkgs.yml` runs daily at 03:17 UTC and changes only `flake.lock`.
- Both can be started manually and stop if `main` moved during validation.
- CI verifies the pins, so it fails when a pinned Nightly has expired upstream. The fix is an update, not a change to CI.
