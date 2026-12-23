# RigD

Client installation from release `v1.5.23`.

## Changes

- `idle_min` now affects only the idle state: `oc-apply-now` runs
  `rig-oc-apply --ignore-idle-min` and applies the profile's normal
  overclocking values even while the miner is active.
- `rig-oc-apply --pre-start` with `idle_min=1` ensures the supported-clock
  cache, releases idle locks and then applies the normal profile instead of
  exiting early.
- Normal idle applies still use `rig-oc-idle` minimum clocks.
- Includes all changes since client 1.5.20: explicit Apply now support,
  RAM idle clock cache with SHA-256 and Xid 62 fix, 5-second miner stop grace,
  idle minimum clocks checkbox, HTTPS miner install URLs, local miner archive
  cache (default 30), AutoFan startup smoothing and hashrate watchdog grace.
- No config format changes.

## Install

With dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.23/install.sh | sudo bash -s --
```

Without dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.23/install.sh | sudo bash -s -- --token '<rig-token>' --yes
```

Check the installer:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.23/install.sh | bash -s -- --check
```

## Full update (one command)

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.23/full-update.sh | sudo bash
```

Release assets: `install.sh`, `full-update.sh`, `rigd-client-1.5.23-full.zip`, `SHA256SUMS.txt`.

Previous stable client: `v1.5.20`.
