# RigD client 1.4.2 - GitHub release

Upload these files to a published GitHub release in `IIIMaxIII/RigD_os`:

- `install.sh`
- `rigd-client-1.4.2-full.zip`
- `SHA256SUMS.txt`

Recommended tag: `v1.4.2`
Recommended title: `RigD client 1.4.2`

The repository must be public and the release must not be a draft.

## Install command

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | sudo bash -s -- --token '<rig-token>'
```

With another server:

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | sudo bash -s -- \
  --server https://example.com \
  --token '<rig-token>'
```

## Check the published installer

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | bash -s -- --check
```

Expected output:

```text
client 1.4.2
```

`install.sh` downloads `rigd-client-1.4.2-full.zip` from the same release tag, verifies
its SHA-256, unpacks it, and runs the bundled `rigd-setup.sh install --yes`.

The default server is `https://163.5.180.229.sslip.io`.
