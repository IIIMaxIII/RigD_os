# RigD

Client installation from release `v1.5.27`.

## Changes

- Stopping all RigD services (updates, reinstall and the setup service-stop
  menu) now stops `rig-miner` before `rig-autofan`. Keeping autofan running
  while the miner exits avoids NVIDIA driver `iovaspaceDestruct` / `pIOVAS`
  leftover-mapping assertions during pcm-miner CUDA teardown.
- `rig-update` rollback uses the same stop order.
- Includes all client 1.5.26 changes.
- No config format changes.

## Install

With dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.27/install.sh | sudo bash -s --
```

Without dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.27/install.sh | sudo bash -s -- --token '<rig-token>' --yes
```

Check the installer:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.27/install.sh | bash -s -- --check
```

## Full update (one command)

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.5.27/full-update.sh | sudo bash
```

Release assets: `install.sh`, `full-update.sh`, `rigd-client-1.5.27-full.zip`, `SHA256SUMS.txt`.

Previous stable client: `v1.5.26`.
