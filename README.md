![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/dariogriffo/tuicr-debian/total)
![GitHub Downloads (all assets, latest release)](https://img.shields.io/github/downloads/dariogriffo/tuicr-debian/latest/total)
![GitHub Release](https://img.shields.io/github/v/release/dariogriffo/tuicr-debian)
![GitHub Release Date](https://img.shields.io/github/release-date/dariogriffo/tuicr-debian)

<h1>
   <p align="center">
     <a href="https://www.debian.org/"><img src="https://github.com/dariogriffo/tuicr-debian/blob/main/debian-logo.png" alt="Debian Logo" width="104"></a>
     <br>tuicr for Debian and Ubuntu
   </p>
</h1>
<p align="center">
 A code review TUI with vim keybindings: review any diff like a GitHub pull request, right from your terminal.
</p>

# tuicr for Debian and Ubuntu

This repository contains build scripts to produce the _unofficial_ Debian and
Ubuntu packages (.deb) for [tuicr](https://github.com/agavra/tuicr/) hosted at
[deb.griffo.io](https://deb.griffo.io)

tuicr reviews your own changes, a teammate's PR or your coding agent's work in
one continuous diff, in Git, Jujutsu or Mercurial repositories. Comment on
lines, ranges and files with vim keybindings, then copy the review to the
clipboard as agent-ready Markdown or post it to GitHub, GitLab, Gitea,
Bitbucket, Azure DevOps or Gerrit.

Supported distros (one package for all of them):
- Debian Bookworm (12), Trixie (13), Forky (14), Sid
- Ubuntu Jammy (22.04), Noble (24.04), Questing (25.10), Resolute (26.04), Stonking (26.10)

Supported architectures:
- amd64 (x86_64)
- arm64 (aarch64)

Upstream only publishes Linux binaries for these two architectures, so there
are no i386, armhf, armel or riscv64 packages.

The package contains upstream's statically linked `tuicr` binary (the musl
build, no runtime dependencies). `git` is recommended; `wl-clipboard` or
`xclip` are suggested for clipboard export (tuicr also falls back to OSC 52 and
tmux).

**Updates come through apt.** Don't run `tuicr update`: it would overwrite the
packaged binary with upstream's. tuicr checks crates.io for a newer version at
startup; turn that off with `--no-update-check` or `no_update_check = true` in
its config file.

This is an unofficial community project to provide a package that's easy to
install on Debian and Ubuntu. If you're looking for the tuicr source code, see
[tuicr](https://github.com/agavra/tuicr/).

## Install/Update

📖 **Step-by-step install guide:** [Debian](https://deb.griffo.io/install-latest-tuicr-in-debian.html) · [Ubuntu](https://deb.griffo.io/install-latest-tuicr-in-ubuntu.html)

### The Debian way

> ⚠️ **apt access requires a yearly subscription**
> ([deb.griffo.io](https://deb.griffo.io)). To use this tool for free, download
> the .deb from the [Releases](https://github.com/dariogriffo/tuicr-debian/releases) page
> and install it manually (see below).

```sh
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb.griffo.io/EA0F721D231FDD3A0A17B9AC7808B4DD62C41256.asc | sudo gpg --dearmor --yes -o /etc/apt/keyrings/deb.griffo.io.gpg
echo "deb [signed-by=/etc/apt/keyrings/deb.griffo.io.gpg] https://deb.griffo.io/apt $(lsb_release -sc 2>/dev/null) main" | sudo tee /etc/apt/sources.list.d/deb.griffo.io.list
sudo apt update
sudo apt install -y tuicr
```

### Manual Installation

1. Download the .deb package for your architecture from
   the [Releases](https://github.com/dariogriffo/tuicr-debian/releases) page.
2. Install the downloaded .deb package.

```sh
sudo apt install ./<filename>.deb
```
## Updating

To update to a new version, just follow any of the installation methods above. There's no need to uninstall the old version; it will be updated correctly.

## Building

### Build for single architecture
```sh
./build.sh <tuicr_version> <build_version> <architecture>
# Example: ./build.sh 0.31.0 1 arm64
```

### Build for all architectures
```sh
./build.sh <tuicr_version> <build_version> all
# Example: ./build.sh 0.31.0 1 all
```

## Roadmap

- [x] Produce a .deb package on GitHub Releases
- [x] Set up a debian mirror for easier updates
- [x] Multi-architecture support (amd64, arm64)

## Disclaimer

- This repo is not open for issues related to tuicr. This repo is only for _unofficial_ Debian packaging.
