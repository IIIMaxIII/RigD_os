# RigD

Client installation from release `v1.4.2`.

With dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | sudo bash -s --
```

Without dialogs:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | sudo bash -s -- --token '<rig-token>' --yes
```

Default server: `https://163.5.180.229.sslip.io`.

Without dialogs, another server:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | sudo bash -s -- \
  --server https://example.com \
  --token '<rig-token>' --yes
```

Check the published installer:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | bash -s -- --check
```

Release assets: `install.sh`, `rigd-client-1.4.2-full.zip`, `SHA256SUMS.txt`.
