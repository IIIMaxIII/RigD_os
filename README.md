# RigD

Client installation from release `v1.5.32`.

## Changes

- `rig-sysinfo static` now reports the installed RAM layout in the static
  inventory: `ram_sticks` (populated slot count) and `ram_modules` (module
  sizes in MB, read from `dmidecode -t memory`; empty slots skipped). Only
  module count and sizes are collected; no type, speed, manufacturer or part
  data. `ram_free` stays in the dynamic block.
- `rig-daemon` uploads client events from the last 7 days (604800 s) instead
  of 3 days and caps each upload to the newest 200 events. The local events
  file remains capped at 200 in `rig-daemon` and `rig-autofan`.
- `rig-autofan` no longer reads `autofan.interval` from config; it uses its
  own fixed 10-second local loop. The bundled `config.example.json` no longer
  includes `interval`.
- No config format changes.

## Install

With dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.32/install.sh | sudo bash -s --
```

Without dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.32/install.sh | sudo bash -s -- --token '<rig-token>' --yes
```

Check the installer:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.32/install.sh | bash -s -- --check
```

## Full update (one command)

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.32/full-update.sh | sudo bash
```

Release assets: `install.sh`, `full-update.sh`, `rigd-client-1.5.32-full.zip`, `SHA256SUMS.txt`.

Previous stable client: `v1.5.27`.
