<h1 align="center">Petrix</h1>

<p align="center"><img src="docs/assets/pets.png?v=2" alt="The seven built-in pets: Slime, Robot, Ghost, Devling, Bluebolt, Starry and Coco" width="720"></p>

<p align="center">A small desktop pet that shows what your coding agent is doing.<br>
Linux, Wayland, built for KDE Plasma first.</p>

---

This repo holds release binaries and notes for [Petrix](https://github.com/anggaaaaaaaaaaar/petrix). The source code, issues and documentation live there; this repo stays small so releases don't carry the whole history.

Supported: Linux x86_64, tested on Fedora KDE Plasma (Wayland).

## Install on Fedora

Run the install script. It checks for the runtime dependencies (the pet overlay is a native Wayland client, so `gtk-layer-shell` is not needed; the binary still links the Tauri runtime, which needs `gtk3`, `webkit2gtk4.1` and `libappindicator-gtk3`), installs any that are missing via `dnf`, downloads the latest release, verifies its checksum, and installs the binary to `~/.local/bin`:

```sh
curl -fsSL https://raw.githubusercontent.com/anggaaaaaaaaaaar/petrix-release/main/install.sh | bash
```

Or do it by hand:

```sh
sudo dnf install gtk3 webkit2gtk4.1 libappindicator-gtk3
sha256sum -c petrix-<version>-linux-x86_64.tar.gz.sha256
tar xzf petrix-<version>-linux-x86_64.tar.gz
install -Dm755 petrix-<version>-linux-x86_64/petrix ~/.local/bin/petrix
petrix
```

Make sure `~/.local/bin` is on your `PATH`. To connect Claude Code:

```sh
petrix hooks install claude-code
```

Want to build from source, see what it does, or make your own pet? See the [petrix repo](https://github.com/anggaaaaaaaaaaar/petrix).

## Update

```sh
petrix --version   # which version you have
petrix update      # is there a newer release? prints the upgrade command, installs nothing
```

To upgrade, run the install script again. It replaces the binary and leaves your settings and pets alone. Quit a running Petrix first, or restart it afterwards.

## Versions

Semantic versioning, starting at `0.1.0`. While the major number is 0, minor releases may change behaviour. Tags look like `v0.1.0` and match the version in the main repo's `Cargo.toml`. See [CHANGELOG.md](CHANGELOG.md).

## License

MIT, see [LICENSE](LICENSE).
