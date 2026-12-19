# Octop-Android

Run TencentCloud Octop locally on Android using Termux and Debian PRoot.

> **Project status:** Initial Android environment setup is working. Octop `1.0.3b12` is installed in the Debian PRoot environment. Interactive Octop initialization and runtime validation are the next steps.

## Goals

- Run Octop locally on the Android device; no cloud-hosted Octop runtime.
- Use Termux with Debian PRoot (ARM64).
- Keep Octop runtime data in `/root/.octop`.
- Keep project files and Python environment in `/root/Octop-Android`.
- Keep this project separate from Freefall and the ChatGPT Termux Bridge.
- Expose only fixed, allowlisted bridge operations; never enable arbitrary shell execution.

## Target environment

- Android 16, ARM64 device
- Termux
- Debian PRoot
- Python 3.12+
- TencentCloud Octop `1.0.3b12`

## Current installation layout

Inside Debian PRoot:

```text
/root/Octop-Android/       # project and virtual environment
/root/Octop-Android/.venv/ # Python virtual environment
/root/.octop/              # Octop runtime state and configuration
```

Octop was installed into the project virtual environment using uv. The PRoot setup uses `UV_LINK_MODE=copy` to avoid hard-link limitations.

## Start / inspect Octop

After entering Debian PRoot:

```bash
export PATH="/root/.local/bin:$PATH"
cd /root/Octop-Android
source .venv/bin/activate
octop --help
```

Do not assume the initialization wizard has completed until `octop init` has been run successfully and its resulting configuration has been checked.

The upstream quick-start documents `octop init`, `octop run`, and a local dashboard at `http://127.0.0.1:8088`. Confirm the installed version's CLI help before relying on exact options.

## Android setup notes

- Install Debian PRoot through `proot-distro` in Termux.
- Install system build dependencies inside Debian, not in the Termux host environment.
- Use Python 3.12 inside Debian.
- Keep secrets out of Git. Do not commit API keys, device tokens, environment files, databases, logs, or personal runtime data.
- This repository contains project documentation and reproducible setup helpers, not a copy of the upstream Octop source or binary packages.

## Repository boundaries

- `Octop-Android`: Octop Android setup, documentation, and safe integration work.
- `chatgpt-termux-bridge`: bridge server and Termux polling agent only.
- `Freefall-Android`: separate project; do not modify as part of Octop work.

## Next milestones

1. Complete and verify `octop init`.
2. Configure an LLM/provider using local environment secrets (never commit them).
3. Start Octop locally and verify the dashboard is reachable from the device.
4. Add narrowly scoped Android/bridge integrations only after reviewing each action's permissions and safety.
5. Document tested startup, shutdown, and recovery commands.

## Security

Treat Octop tools and agents as privileged automation. Keep the dashboard bound to loopback unless a separately reviewed authentication and network-access design is in place. Do not expose port 8088 publicly by default.
