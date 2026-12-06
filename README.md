# RigD - dev

Dev pre-release: client **1.5.3** (`v1.5.3-dev.1`).

## Client updater

- Removed the leading blank line before the login banner.
- Removed the duplicate client version from the bottom TUI status line.
- The bottom TUI status line keeps the host name.
- Includes the detached `rigd-update.service` updater with backup and
  rollback.

## Install

With dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.3-dev.1/install.sh | sudo bash -s --
```

Without dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.3-dev.1/install.sh | sudo bash -s -- --token '<rig-token>' --yes
```

Check the installer:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.3-dev.1/install.sh | bash -s -- --check
```

## Full update (one command)

This runs the full installer in a detached systemd unit, so the update
continues even when the rig restarts its services:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.3-dev.1/full-update.sh | sudo bash
```

The rig will go offline for 1-2 minutes and reconnect automatically.
The existing config is preserved.

Release assets: `install.sh`, `full-update.sh`, `rigd-client-1.5.3-full.zip`,
`SHA256SUMS.txt`.

The stable client remains `v1.4.2`.
