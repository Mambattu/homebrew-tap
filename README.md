# Mambattu/homebrew-tap

```sh
brew tap mambattu/tap
brew trust mambattu/tap   # newer Homebrew refuses untrusted third-party taps
```

| Name | Install | What it is |
|---|---|---|
| [orca](https://github.com/Mambattu/orca) | `brew install --cask mambattu/tap/orca` | Signed build of [stablyai/orca](https://github.com/stablyai/orca) with Mambattu patches. Installs as `Orca.app`, replaces an upstream install, and updates itself from Mambattu/orca releases. |
| orca@rc | `brew install --cask mambattu/tap/orca@rc` | Release candidates of the above. |
| [vicinae-mambattu](https://github.com/Mambattu/vicinae) | `brew install --cask mambattu/tap/vicinae-mambattu` | Signed build of [vicinaehq/vicinae](https://github.com/vicinaehq/vicinae) with Mambattu patches, including TLS 1.3. Installs as `Vicinae.app`, replaces an upstream install, and updates itself from Mambattu/vicinae releases. |
| buzz-backend-docker | `brew install mambattu/tap/buzz-backend-docker` | Run Buzz agents on your own server: remote-agent backend for any Docker host. |

Formulae and casks are published by each project's release workflow; don't edit them by hand.

## Problems

Open a GitHub issue on the project the formula or cask comes from: [Mambattu/orca](https://github.com/Mambattu/orca/issues)
for `orca` and `orca@rc`; for anything else, the homepage shown by `brew info <name>`.
