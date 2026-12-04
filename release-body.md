# RIGD client 1.4.2

Client 1.4.2. Server 1.9.2.

## Default server

- The installer now uses `https://163.5.180.229.sslip.io` by default when
  `--server` is not specified.
- On a fresh interactive install the URL prompt shows the default; press
  Enter to accept it.
- `--server` still overrides the default.
- Existing `server.url` in `config.json` is preserved.
- `config.example.json` now contains the real server URL instead of
  `YOUR_VPS_IP`.

## Install

```bash
curl -fsSL https://github.com/IIIMaxIII/RigD_os/releases/download/v1.4.2/install.sh | sudo bash -s -- --token '<rig-token>'
```

The installer downloads the full client archive, verifies its SHA-256 and preserves the existing config on update.
