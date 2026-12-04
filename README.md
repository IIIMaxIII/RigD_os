# RigD

Client installation from release `v1.4.2`:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | sudo bash -s -- --token '<rig-token>'
```

Default server: `https://163.5.180.229.sslip.io`.

Another server:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | sudo bash -s -- \
  --server https://example.com \
  --token '<rig-token>'
```

Check the published installer:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | bash -s -- --check
```

Release assets: `install.sh`, `rigd-client-1.4.2-full.zip`, `SHA256SUMS.txt`.
