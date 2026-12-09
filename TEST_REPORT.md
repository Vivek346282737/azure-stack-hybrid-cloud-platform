# Test report

Results are generated from commands actually run in this workspace. Tests cover the existing trading behavior plus ARM JSON structure, paper-trading defaults, and artifact presence. ARM deployment, live Azure Stack API calls, Terraform apply, Linux host execution, Windows Server/AD, Docker daemon execution, and failover remain environment-dependent unless explicitly marked below.

| Command | Result |
|---|---|
| `py -3.11 -m venv .venv` + `pip install -e . pytest` | PASS; fresh environment created and dependencies installed |
| `.venv\Scripts\python -m pytest -q` | PASS: 16 passed in 2.98s |
| PowerShell ARM JSON validation | PASS: 5 resources and string output validated |
| `scripts/health_check.ps1` | PASS: OS, disk capacity, Event Log, Windows Firewall |
| `scripts/backup.ps1` | PASS: timestamped ZIP created and moved to temporary validation storage |
| Monitoring dashboard | PASS: Python HTTP server returned HTTP 200 for `/index.html`; expected dashboard content present |
| Monitoring API | PASS: `/api/health` returned memory 79.0%, disk 68.77%, paper mode true, and explicit local Azure Stack simulation status |
| Backup restoration | PASS: ZIP restored into a temporary directory and produced 1 file |
| `docker compose config` | BLOCKED: Docker CLI not installed |
| Terraform 1.17.3 `fmt -check`, `init -backend=false`, `validate` | PASS; AzureRM v3.117.1 provider initialized and configuration validated |
| Bash syntax/execution | BLOCKED: WSL is not installed and Bash is unavailable |

Terraform 1.17.3 and Azure CLI 2.94.1 are installed. Azure CLI was verified directly from `C:\Program Files\Microsoft SDKs\Azure\CLI2\wbin\az.cmd`; no `az login` was performed, and `az account show` correctly reported that authentication is not configured. Docker Desktop installation reached its administrator/UAC boundary and was stopped without changing project data. WSL reported that it is not installed. Docker Desktop, WSL 2, Ubuntu, Bash, Docker Compose runtime testing, and Linux-host execution therefore remain blocked pending administrator approval and possibly a restart.

The previous broken environment was preserved outside the repository at `%TEMP%\trading_bot_validation\venv-broken-20261209-103403`. No cloud resources or real trades were used.
