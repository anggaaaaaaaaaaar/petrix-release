# Petrix releases

Prebuilt binaries of [Petrix](https://github.com/anggaaaaaaaaaaar/petrix), a desktop pet that shows what your coding agent is doing. This repo holds only release assets and notes; the code lives in the main repo.

Supported: Linux x86_64, tested on Fedora KDE Plasma (Wayland).

## Install on Fedora

The pet overlay is a native Wayland client, so `gtk-layer-shell` is not needed. The binary still links the Tauri runtime, which needs:

```sh
sudo dnf install gtk3 webkit2gtk4.1 libappindicator-gtk3
```

Download the latest tarball and its checksum from the [Releases page](../../releases), then:

```sh
sha256sum -c petrix-<version>-linux-x86_64.tar.gz.sha256
tar xzf petrix-<version>-linux-x86_64.tar.gz
install -Dm755 petrix-<version>-linux-x86_64/petrix ~/.local/bin/petrix
petrix
```

Make sure `~/.local/bin` is on your `PATH`. To connect Claude Code:

```sh
petrix hooks install claude-code
```

## Versions

Semantic versioning, starting at `0.1.0`. While the major number is 0, minor releases may change behaviour. Tags look like `v0.1.0` and match the version in the main repo's `Cargo.toml`. See [CHANGELOG.md](CHANGELOG.md).
