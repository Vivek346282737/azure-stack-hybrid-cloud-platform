# Tooling checkpoint

Created before the WSL 2/Docker Desktop system-install attempt.

Current branch: azure-stack-architect-upgrade-2026-12
Last completed commit: 92ee0e3 docs: record local tooling validation limits

Completed and not to be repeated:

- Python 3.11.9 environment; 17 tests passing.
- Terraform 1.17.3 installed; fmt/init/validate passing.
- Azure CLI 2.94.1 installed; verified directly from the Microsoft CLI path; no login performed.
- ARM, PowerShell, monitoring, backup/recovery, and Git validation completed.

Remaining system-level work:

1. Install WSL 2 and Ubuntu; verify Bash and run Linux scripts.
2. Install/start Docker Desktop; verify Docker Compose, build, runtime, health, networking, logs, restart, and clean shutdown.
3. Update TEST_REPORT.md, README.md, and JD_KEYWORD_MAPPING.md with only observed results.
4. Create one final commit; do not push.

Current tool state after the installation attempt:

- Docker Desktop 4.102.0 is installed.
- Docker executable is present at the official installation path.
- Docker Desktop Linux engine cannot start because WSL 2 is not installed.
- WSL command is installed and hardware virtualization is now detected (`HypervisorPresent=True`).
- `wsl --install -d Ubuntu` completed with Windows reporting that changes will not be effective until reboot.
- Ubuntu is not yet initialized; no Linux validation has been performed.

Post-restart verification on the resumed session still reports:

- WSL 2 cannot start because virtualization is not enabled.
- No Ubuntu distribution is installed.
- Docker Desktop processes are present, but the Docker engine does not respond to `docker version`.
- The non-WSL final suite remains healthy: 17 Python tests passed, PowerShell health checks passed, Terraform fmt/init/validate passed, ARM resource validation reported 5 resources, and Azure CLI 2.94.1 was verified without login.

The remaining Linux/Docker validation is blocked by the machine state, not by the repository. Do not claim WSL or Docker runtime evidence until `wsl --list --verbose` shows Ubuntu version 2 and `docker version` shows a Server section.
