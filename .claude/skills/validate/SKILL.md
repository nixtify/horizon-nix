---
name: validate
description: Check, build and test horizon-nix. Use after every file change, before every commit, and when CI fails.
---

# Validate

```bash
python3 tests/update_test.py            # release selection, checksums, signatures
python3 tests/install_layout_test.py    # builds all packages from fake archives
nix flake show --no-write-lock-file
nix flake check --no-write-lock-file --print-build-logs
```

- Git-track new files first, otherwise the flake does not see them.
- `flake.lock` must stay unchanged unless the task is a dependency update.
- For documentation-only changes, `nix flake show` is enough.
- The layout test does not prove that the real binaries start or that graphics work. Say so when you report results.
