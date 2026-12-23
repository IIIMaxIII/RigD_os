# RigD

Client installation from release `v1.5.26`.

## Changes

- Fixed `rig-daemon` startup error `internet_state_load: command not found`
  by loading internet-mode state after the function definitions.
- `rig-console` reads the client version from `/opt/rigd/VERSION` instead of
  a stale hardcoded version.
- `rig-miner-session` boot-delay handling reapplies the normal profile after
  releasing idle clocks, matching a normal active start.
- `rig-update` records a `failed` status on download/verification errors and
  interruption.
- `rig-autofan` and `rig-daemon` share the events lock; autofan checks config
  stat before reparsing; watchdog guards against non-finite numbers.
- Shared `rig-gpu-common.sh` telemetry and `rig-miner-common.sh` package
  helpers; fewer jq calls in `rig-oc-apply` and `rig-daemon` (batched
  response flags), batched GPU UUID query in `rig-oc-idle`, shared internet
  check via `rig-watchdog-eval --internet`.
- Config example updated, stale `rig-miner.service` comment fixed, setup no
  longer requires `screen`.
- Includes all changes since client 1.5.20 (including idle_min active-mode
  behavior from 1.5.23).
- No config format changes.

## Install

With dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.26/install.sh | sudo bash -s --
```

Without dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.26/install.sh | sudo bash -s -- --token '<rig-token>' --yes
```

Check the installer:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.26/install.sh | bash -s -- --check
```

## Full update (one command)

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.26/full-update.sh | sudo bash
```

Release assets: `install.sh`, `full-update.sh`, `rigd-client-1.5.26-full.zip`, `SHA256SUMS.txt`.

Previous stable client: `v1.5.23`.
