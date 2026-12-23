# RigD

Client installation from release `v1.5.20`.

## Changes

- New profile checkbox **In idle, set minimum clocks (auto)**: while the miner is inactive, RigD applies the lowest supported core/memory clocks for each GPU with zero offsets.
- Supported clock lists are probed once per boot at miner pre-start and cached in RAM at `/run/rigd/oc-idle-cache.tsv` with a SHA-256 checksum in `/run/rigd/oc-idle-cache.tsv.sha256`; idle applies after stop use only the validated cache and never call `nvidia-smi --query-supported-clocks` again.
- If the cache is missing or corrupted, idle leaves clocks unchanged instead of probing.
- Fixed Xid 62 / "GPU requires reset" on RTX 5070 Ti caused by calling `nvidia-smi --query-supported-clocks` after mining stopped.
- The selected OC profile is applied only while the miner is inactive (including boot before start and after stop), never while the miner is running; profile changes are deferred until it stops. Idle locks are released before the miner starts, so the miner keeps its own OC.
- OC apply is serialized with `flock`; `rig-nvtool` falls back to the public NVML locked-clock API when the internal command reports success without applying core or memory clocks; clock verification tolerance is 15 MHz.
- Miner stop grace is 5 seconds after Ctrl-C before the tmux session is killed; service stop timeout is 30 seconds; daemon-initiated restarts allow 60 seconds.
- `rig-daemon` and `rig-miner` accept any HTTPS miner install URL, not only GitHub; HTTP URLs remain rejected.
- `rig-miner` caches downloaded archives in `/opt/rigd/miners/cache/<sha256(url)>.tar.gz` and reuses the cached archive on repeated installs of the same URL; `--refresh` / `--force-download` forces a fresh download; corrupted cache is re-downloaded; archives are validated for unsafe paths; `RIGD_MINER_CACHE_KEEP` controls retention (default 30 archives).
- `rig-autofan` no longer spikes fans to 80-100% when GPU temperature jumps from idle while still below the target; fan speed increases are capped at +15% per cycle.
- No config format changes.

## Install

With dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.20/install.sh | sudo bash -s --
```

Without dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.20/install.sh | sudo bash -s -- --token '<rig-token>' --yes
```

Check the installer:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.20/install.sh | bash -s -- --check
```

## Full update (one command)

This runs the full installer in a detached systemd unit, so the update
continues even when the rig restarts its services:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.20/full-update.sh | sudo bash
```

The rig will go offline for 1-2 minutes and reconnect automatically.
The existing config is preserved.

Release assets: `install.sh`, `full-update.sh`, `rigd-client-1.5.20-full.zip`, `SHA256SUMS.txt`.

Previous stable client: `v1.5.10`.