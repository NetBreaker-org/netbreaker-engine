## Installation

### Requirements

- Linux
- Go (version required by `go.mod`), only needed to build from source

### Build

Run as your normal user, **not** root:

```sh
./build.sh
```

This produces `main/netbreaker`.

### Install (system-wide)

```sh
sudo ./install.sh
```

| Path                        | Contents            |
| --------------------------- | ------------------- |
| `/usr/local/bin/netbreaker` | The binary          |
| `/etc/netbreaker/`          | Configuration files |
| `/var/log/netbreaker/`      | Logs                |

Existing config files are never overwritten on reinstall or upgrade.

### Install (without root)

```sh
PREFIX=$HOME/.local \
SYSCONFDIR=$HOME/.config \
LOGDIR=$HOME/.local/state \
./install.sh
```

Make sure `$HOME/.local/bin` is in your `PATH`.

### Run

```sh
netbreaker -h
```

### Upgrade

```sh
git pull
./build.sh
sudo ./install.sh
```

### Uninstall

```sh
sudo ./uninstall.sh            # removes the binary only
sudo ./uninstall.sh --purge    # also removes config and logs
```

If you installed with custom paths, pass the same `PREFIX`, `SYSCONFDIR` and `LOGDIR` values when uninstalling. The repository itself is never touched.

### Troubleshooting

| Message | Fix |
|---------|-----|
| `Binary not found` | Run `./build.sh` before `./install.sh`. |
| `Cannot write to ...` | Run `install.sh` with `sudo`, or set `PREFIX`, `SYSCONFDIR` and `LOGDIR`. |
| `Go not found` | Install Go. If it is installed, make sure it is in your `PATH` (the official tarball installs to `/usr/local/go/bin`). |
| `Do not build as root` | Run `./build.sh` without `sudo`. |
| `Permission denied` running `./build.sh` or `./install.sh` | The script isn't executable. Run `chmod +x build.sh install.sh uninstall.sh`, or invoke it as `sh ./build.sh`. |
| `/bin/sh^M: bad interpreter` | The scripts have Windows (CRLF) line endings. Run `dos2unix *.sh`, or re-clone with `git config core.autocrlf false`. |
| `go: go.mod requires go >= X.Y` | Your Go is too old (distro `golang-go` packages often are). Install a current version from https://go.dev/dl/. |
| Go tries to download a toolchain and fails | You're offline or behind a firewall. Install the required Go version manually and set `GOTOOLCHAIN=local`. |
| `permission denied` in `~/.cache/go-build` or `~/go` during build | A previous build ran as root. Run `sudo chown -R $USER ~/.cache/go-build ~/go` and rebuild as your normal user. |
| `netbreaker: command not found` | The install directory isn't in your `PATH`. For `/usr/local/bin`, open a new shell or run `hash -r`. For user installs, add `$HOME/.local/bin` to `PATH`. |
| `permission denied` reading config or writing logs as a normal user | After `sudo ./install.sh`, config and logs are owned by root. Run `netbreaker` with `sudo`, or use a user-level install. |