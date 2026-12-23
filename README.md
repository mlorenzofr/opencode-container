# OpenCode Container (Podman)

Run [OpenCode](https://opencode.ai) inside an isolated, lightweight `debian:bookworm-slim` container using Podman, with persistent configuration, authentication, and workspace mounting.

## Build the Image

From the directory containing your `Containerfile`, run:

```bash
podman build -t opencode-dev -f Containerfile .
```

## Volumes

To keep your settings, credentials, and session history across ephemeral container runs—while allowing OpenCode to edit your project files—three host directories are mounted:

| Host Path | Container Path | Purpose |
| :--- | :--- | :--- |
| `~/.config/opencode` | `/home/dev/.config/opencode` | Stores `opencode.json` configuration and global rules (`AGENTS.md`). |
| `~/.local/share/opencode` | `/home/dev/.local/share/opencode` | Stores API credentials (`auth.json`), session history, and logs. |
| `$(pwd)` (Current Dir) | `/workspace` | Mounts your local project directory into the container workspace. |

> **Note:** Create the configuration directories on your host before running the container for the first time so Podman does not initialize them with incorrect ownership:
> ```bash
> mkdir -p ~/.config/opencode ~/.local/share/opencode
> ```

## Run OpenCode

Navigate to any project directory on your host and launch the OpenCode TUI directly:

```bash
podman run --rm -it \
  --userns=keep-id \
  -v ~/.config/opencode:/home/dev/.config/opencode:Z \
  -v ~/.local/share/opencode:/home/dev/.local/share/opencode:Z \
  -v "\$(pwd)":/workspace:Z \
  opencode-dev
```

## Bash Alias

Add the following alias to your `~/.bashrc` so you can launch OpenCode from any folder by typing `opencode`:

```bash
alias opencode='podman run --rm -it --userns=keep-id -v ~/.config/opencode:/home/dev/.config/opencode:Z -v ~/.local/share/opencode:/home/dev/.local/share/opencode:Z -v "$(pwd)":/workspace:Z opencode-dev'
```
