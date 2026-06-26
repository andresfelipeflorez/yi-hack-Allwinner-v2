# yi-hack devcontainer (Apple Silicon / ARM Mac)

## Quick check on your Mac (run this first)

```bash
bash .devcontainer/verify.sh
```

If it fails, your local `.devcontainer/Dockerfile` is still the **old** file. The build log error `zlibc` and `VARIANT=debian-10` means VS Code is building that old Dockerfile, not the fixed one.

## Fix: update local devcontainer files

From your repo root on the Mac:

```bash
git fetch origin
git checkout feature/onvif-rtsp-fixes-a43e   # or your branch with devcontainer fixes
# OR copy the three files manually: Dockerfile, devcontainer.json, docker-compose.yml
bash .devcontainer/verify.sh
```

## Docker Desktop

Settings → General → **Use Rosetta for x86_64/amd64 emulation on Apple Silicon** → restart Docker.

Pre-pull:

```bash
docker pull --platform linux/amd64 mcr.microsoft.com/devcontainers/base:bookworm
```

## Rebuild in VS Code

**Dev Containers: Rebuild Container Without Cache**

Build log should show `bookworm` and must **not** show `zlibc` or `VARIANT=debian-10`.

## Build firmware (Yi Dome Guard = r35gb)

```bash
git submodule update --init --recursive
./scripts/compile.sh
sudo ./scripts/pack_fw.sh r35gb
ls -la out/r35gb/
```
