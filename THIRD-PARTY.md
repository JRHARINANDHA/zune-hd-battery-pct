# Third-party code

## Project Lyra SDK

`sdk/include/lyra.h` and `sdk/src/lyra_client.c` are copied from [Project Lyra](https://github.com/project-lyra-zune/project-lyra), MIT License, Copyright (c) 2026 magicisinthehole and the Project Lyra contributors. The license text is kept in [`sdk/LICENSE`](sdk/LICENSE).

The IAT slot constants used to chain `XuiSceneCreateEx` come from Project Lyra's own `mods_icon_host.h` (open-source), not from a copied Microsoft disassembly listing.

Mod packaging uses Project Lyra's `modkit` from a local Lyra checkout. It is not vendored here.

## Firmware

This repository does **not** include Microsoft firmware binaries, dumps, or disassembly listings. An optional import audit can be pointed at a locally extracted 4.5.114 `coredll.dll`; see [BUILDING.md](BUILDING.md).
