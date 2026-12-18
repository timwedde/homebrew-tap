# Tim Wedde’s Homebrew tap

## Kestrel

[Kestrel](https://github.com/timwedde/kestrel) connects a Mac to multiple Tailscale networks at once. The formula installs the prebuilt CLI and background daemon on Apple silicon.

### Install

```sh
brew install timwedde/tap/kestrel
sudo brew services start timwedde/tap/kestrel
kestrel add Personal
kestrel status
```

The service runs as root at boot. Run the CLI as a local Mac administrator. Repeat `kestrel add` with a different name for each network.

### Raycast

Open Raycast and run `kestrel raycast install` once without sudo. The extension updates automatically with Kestrel. Check its status with `kestrel raycast status`.

### Update

```sh
sudo brew services stop timwedde/tap/kestrel
brew update
brew upgrade timwedde/tap/kestrel
sudo brew services start timwedde/tap/kestrel
```

### Build from source

Use `brew install --HEAD timwedde/tap/kestrel` to build the latest development version.
