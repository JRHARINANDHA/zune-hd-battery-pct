# Building Battery %

You do not need to build from source to use the mod. Use [`releases/battery-pct-1.0.1.zmod`](releases/battery-pct-1.0.1.zmod).

## Host tests

Requires `gcc`.

```sh
./tests/run_tests.sh
```

## Device binaries

Cross-compilation uses Wine, the Visual Studio 2008 ARM compiler, and OpenZDK, matching the usual Project Lyra native-mod toolchain. See Project Lyra's [BUILDING.md](https://github.com/project-lyra-zune/project-lyra/blob/main/BUILDING.md).

Required environment:

| Variable | Meaning |
| --- | --- |
| `ZUNE_TOOLCHAIN` | Directory containing `openzdk/` and `vc9/` (`cl.exe`, `link.exe`) |
| `LYRA_ROOT` | A [Project Lyra](https://github.com/project-lyra-zune/project-lyra) checkout, for `modkit` and optionally `tools/xui/xuib-inspect.py` |

Optional:

| Variable | Meaning |
| --- | --- |
| `LYRA_SDK` | Override the vendored `sdk/` (defaults to `./sdk`, then `$LYRA_ROOT/sdk`) |
| `ZUNE_FIRMWARE_COREDLL` | Path to an extracted 4.5.114 `coredll.dll` for an import audit. If unset, the audit is skipped. |

```sh
export ZUNE_TOOLCHAIN=/path/to/toolchain
export LYRA_ROOT=/path/to/project-lyra
./build.sh
```

Output goes to `out/battery-pct/` (`battpctd.exe`, `battpct_ui.dll`, `scenes/BattPct.xur`, `manifest.json`, the `.zmod`, and `SHA256SUMS`). The Wine prefix is `out/wine`. A checked-in `scenes/BattPct.xur` is this project's generated XUIB fragment, not a firmware file; `tools/build_xur.py` can rebuild it.

## Regenerating a feed

```sh
export LYRA_ROOT=/path/to/project-lyra
export FEED_BASE_URL=https://example.com
./scripts/build-feed.sh
```

This writes `feed/feed.json` and `feed/mods/battery-pct-1.0.1.zmod` in the format Project Lyra's `modkit` / `tools/publish-repo.sh` produces.
