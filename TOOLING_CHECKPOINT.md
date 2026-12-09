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

Next action after the required reboot: run `wsl --status`, `wsl --list --verbose`, complete Ubuntu first-run username/password setup if prompted, start Docker Desktop, and continue Docker/Ubuntu validation. Do not repeat Python, Terraform, Azure CLI, ARM, or completed application tests unless final verification requires it.
