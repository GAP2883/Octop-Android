# Android setup

This project runs Octop inside Debian PRoot hosted by Termux. Octop itself runs on the phone; the Render-hosted bridge is a separate command relay and is not the Octop runtime.

## Expected directories

```text
/root/Octop-Android
/root/Octop-Android/.venv
/root/.octop
```

## Installed versions

- Python: 3.12.16
- Octop: 1.0.3b12
- Architecture: ARM64

## Environment activation

Inside Debian PRoot:

```bash
export PATH="/root/.local/bin:$PATH"
cd /root/Octop-Android
source .venv/bin/activate
python --version
octop --help
```

## Setup dependencies

The existing fixed setup action installs Debian packages needed for Python builds and common native dependencies, installs uv, installs Python 3.12, creates the virtual environment, and installs the pinned Octop version.

The setup action is implemented in the separate `chatgpt-termux-bridge` repository. Keep bridge implementation changes there; this repository is the Octop Android project and documentation.

## Initialization

First inspect the installed command:

```bash
octop init --help
```

Then follow the CLI help and complete initialization. Do not guess interactive flags or write provider credentials into tracked files.

## Local dashboard

The upstream quick-start uses port 8088. Once the installed CLI confirms the run command, start it locally and test from the Android device at:

```text
http://127.0.0.1:8088
```

Keep the service loopback-only unless remote access has been explicitly designed and secured.
