# RigD - dev

Dev pre-release: client **1.5.2** (`v1.5.2-dev.1`).

## Client updater

- Added `rigd-update.service`, a detached updater.
- The web panel can update the client to the latest stable GitHub release.
- The updater verifies SHA-256, keeps a backup and rolls back on failure.

## Install

With dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.2-dev.1/install.sh | sudo bash -s --
```

Without dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.2-dev.1/install.sh | sudo bash -s -- --token '<rig-token>' --yes
```

Check the installer:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.2-dev.1/install.sh | bash -s -- --check
```

## Full update (one command)

This runs the full installer in a detached systemd unit, so the update
continues even when the rig restarts its services:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.2-dev.1/install.sh -o /tmp/rigd-install.sh && sudo systemd-run --unit=rigd-full-update-$(date +%s) --collect --property=Type=oneshot --property=TimeoutStartSec=1800 bash /tmp/rigd-install.sh --yes
```

The rig will go offline for 1-2 minutes and reconnect automatically.
The existing config is preserved.

Release assets: `install.sh`, `rigd-client-1.5.2-full.zip`, `SHA256SUMS.txt`.

The stable client remains `v1.4.2`.
