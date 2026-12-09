# Azure Stack Hybrid Trading Platform

An enterprise-oriented hybrid cloud and infrastructure automation portfolio project for the Accenture Technology Architect Associate target (ATCI-5781497-S2073563). The existing rule-based trading, backtesting and risk-management workload is retained as a paper-trading application; the new platform demonstrates Azure Stack Hub architecture, IaC, administration, security, monitoring and DevOps.

## Implemented

- Azure Stack Hub-oriented ARM template for VNet, subnet, NSG, public IP, NIC and Linux VM.
- Terraform scaffold limited to core resource types, with compatibility caveats and no automatic provider registration.
- Docker Compose workflow, local dashboard, CI tests, health checks and backup/recovery scripts.
- Bash Linux administration lab and PowerShell Windows administration lab, explicitly separating Windows 11 validation from Windows Server/AD evidence.
- Architecture, deployment, security, monitoring, DR, troubleshooting, interview and resume documentation.

## Local run

```powershell
py -m venv .venv
.\\.venv\\Scripts\\Activate.ps1
pip install -e .
pytest -q
python -m http.server 8080 --directory monitoring
```

The project constrains Pandas to `<3.0` and NumPy to `<2.3` for a reproducible Windows/Python 3.11 environment. The dashboard exposes actual local metrics at `/api/health`.

Terraform 1.17.3 and Azure CLI 2.94.1 are installed locally. Azure CLI is intentionally not authenticated. Docker Desktop and WSL 2 require administrator approval on this Windows installation.

Use paper trading or backtesting only. Do not add exchange keys to Git. Docker validation is `docker compose config`; an actual build requires Docker Desktop. The Dockerfile now builds the existing `scripts/run_bot.py` paper-trading entry point and does not reference nonexistent application paths.

## Azure Stack boundary

The ARM template is locally validated but not deployed from this workstation. Azure Stack Hub requires a target build, quota, registered resource providers, supported API profile, endpoint, credentials and approved marketplace images. See [AZURE_STACK_GUIDE.md](AZURE_STACK_GUIDE.md) and [JD_KEYWORD_MAPPING.md](JD_KEYWORD_MAPPING.md).

The original modules under `src/trading_bot` remain the application domain: exchange abstraction, execution, backtesting, strategies, regime detection, risk and logging.
