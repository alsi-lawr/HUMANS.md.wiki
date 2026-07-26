# Casefile documentation captures

The committed PNG stills and terminal WebP are generated from a disposable public Store. They contain
no user configuration, centralized planning data, or secrets.

## Provenance

| Input | Pinned identity |
| --- | --- |
| Casefile | Published annotated tag `v0.3.4`, commit `7cd49f04aacc34f3f7b27d60aa0c2ee3f771c5e7`, tree `619e71f0cb34839d3d2e8898fc193e25e53ef18a` |
| Browser capture | [Viset](https://github.com/getviset/Viset) `370ef7b656378487486a498589cac6419cfcd861` |
| Terminal capture | [VHS fork](https://github.com/alsi-lawr/vhs) `bb4e27a982f4f126b3c71bbab8cbb08bad02002a` |

`fixture/demo-store/` is a template without a progress log. `prepare-demo-store.sh` copies it into
task scratch, bootstraps progress, and records the visible states only through
`transition-ticket-progress.py`. The scripts intentionally reject a release or tool revision
mismatch.

## Regenerate

Run from a clean checkout with Nix, Cargo, and the pinned Viset/VHS checkouts available. Keep every
build, browser profile, index, preview, and generated output in task scratch—not `/tmp`:

```sh
./captures/run.sh \
  /path/to/HUMANS.md \
  /path/to/Viset \
  /path/to/vhs \
  /path/to/HUMANS.md/.agent-workspace/wiki-captures
```

The runner builds the CLI from the checked `v0.3.4` source, validates the fixture, captures the
browser Board with Viset, and records the terminal TUI with VHS’s synchronized `record` mode. Only
reviewed media is copied into `assets/casefile/`.
