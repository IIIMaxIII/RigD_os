# RigD - dev

Dev pre-release: client **1.5.0** (`v1.5.0-dev.1`).

> This is a pre-release.

## Install

With dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.0-dev.1/install.sh | sudo bash -s --
```

Without dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.0-dev.1/install.sh | sudo bash -s -- --token '<rig-token>' --yes
```

Check the published installer:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.0-dev.1/install.sh | bash -s -- --check
```

Expected output:

```text
client 1.5.0
```

Release assets: `install.sh`, `rigd-client-1.5.0-full.zip`, `SHA256SUMS.txt`.

The stable client remains `v1.4.2`.
