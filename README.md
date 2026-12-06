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

## Update from 1.5.1

One command:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.2-dev.1/update.sh | sudo bash
```

If the patch refuses because of a version or file hash mismatch:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.2-dev.1/update.sh | sudo bash -s -- --force
```

Check the patch without installing:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.2-dev.1/update.sh | bash -s -- --check
```

The updater downloads `rigd-client-1.5.1-to-1.5.2-patch.zip`, verifies its SHA-256 and
runs the client patch. The existing config is preserved.

Release assets: `install.sh`, `update.sh`, `rigd-client-1.5.2-full.zip`, `rigd-client-1.5.1-to-1.5.2-patch.zip`,
`SHA256SUMS.txt`.

The stable client remains `v1.4.2`.
