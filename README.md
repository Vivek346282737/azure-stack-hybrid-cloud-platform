# Azure Stack Hybrid Cloud & Infrastructure Automation Platform

![CI](https://github.com/Vivek346282737/azure-stack-hybrid-cloud-platform/actions/workflows/ci.yml/badge.svg)
![Python](https://img.shields.io/badge/Python-3.11-blue)
![Terraform](https://img.shields.io/badge/Terraform-validated-844FBA)
![Azure Stack](https://img.shields.io/badge/Azure%20Stack-Hub--oriented-0078D4)
![Tests](https://img.shields.io/badge/tests-17%20passed-2ea44f)

Azure Stack-oriented hybrid infrastructure architecture and automation project using a safe paper-trading application as the demonstration workload.

## What this project demonstrates

- Azure Stack Hub-oriented hybrid cloud and Technology Architecture design.
- Terraform + ARM Infrastructure as Code for VNet, subnet, NSG, NIC, public IP, and VM resources.
- PowerShell administration automation and Linux/Bash administration tooling.
- Local monitoring and health API with actual host metrics.
- Backup/recovery, security/governance, troubleshooting, and CI/CD validation.
- A paper-trading workload kept safe and separate from the platform identity.

## Overview

This project uses an existing rule-based trading/backtesting application as a safe, paper-trading workload for demonstrating Technology Architecture, Azure Stack Hub-oriented infrastructure, hybrid-cloud design, system administration, monitoring, security, and DevOps. It is targeted specifically to the Accenture Technology Architect Associate posting, Job ID ATCI-5781497-S2073563.

## Project summary

Terraform and ARM templates define Azure Stack Hub-oriented VNet, subnet, NSG, NIC, and Linux VM resources for a paper-trading application workload. The application remains a safe demonstration workload for the infrastructure platform.

## Status

Locally validated through the project test suite and GitHub Actions CI. The infrastructure has not been deployed to a live Azure Stack Hub.

## Validated by CI

The workflow in `.github/workflows/ci.yml` runs these checks:

- `pytest -q`
- Bash syntax validation with `bash -n`
- ARM template JSON validation
- `docker compose config`
- Terraform `fmt -check`, `init -backend=false`, and `validate`

## Not yet done

- Live Azure Stack Hub deployment.
- Load or performance testing.
- A tested disaster recovery restore in a live infrastructure environment.

## Architecture

```mermaid
flowchart LR
  App[Paper-trading application] --> CI[GitHub Actions]
  CI --> IaC[ARM + Terraform validation]
  IaC --> Hub[Azure Stack Hub ARM endpoint]
  Hub --> Net[VNet / subnet / NSG]
  Net --> VM[Linux VM workload]
  App --> Obs[Local monitoring API/dashboard]
  App --> DR[Backup / restore]
  Admin[PowerShell + Bash administration] --> Obs
```

The ARM definition models a resource group workload with a virtual network, application subnet, network security group, public IP, NIC, and Linux VM. Terraform expresses the core resource-group/VNet/subnet foundation. IAM/RBAC, API profiles, capacity planning, high availability, load balancing, recovery objectives, and lifecycle operations are documented for a real Hub/ASDK engagement; no Azure Stack deployment is claimed.

## Technology stack

Python 3.11, pytest, Pandas/NumPy, CCXT paper-trading adapter, Dockerfile, Docker Compose, Terraform 1.17.3, AzureRM provider 3.117.1, ARM JSON, PowerShell, Bash, GitHub Actions, and a dependency-free Python monitoring server.

## Implemented components

- `src/trading_bot/`: preserved trading, backtesting, strategy, risk, execution, exchange, regime, and logging workload.
- `infra/azurestack/`: Azure Stack Hub-oriented ARM template, secure password parameter, VNet/subnet/NSG/NIC/public IP/VM definitions, and API-profile guidance.
- `infra/terraform/`: validated Terraform foundation with provider lock file; no apply configuration or credentials.
- `scripts/`: PowerShell and Bash health, backup, and restore automation.
- `monitoring/`: local dashboard and `/api/health` endpoint with actual local memory/disk metrics; Azure Stack status remains `not_connected_local_simulation`.
- `.github/workflows/ci.yml`: Python tests, compilation, Bash syntax, ARM JSON, Terraform validation, and Compose schema checks in CI.
- Documentation: architecture, Azure Stack, deployment, security, monitoring, disaster recovery, troubleshooting, JD mapping, resume bullets, and interview preparation.

## Local setup

```powershell
py -3.11 -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -e .
pip install pytest
pytest -q
python monitoring/server.py --port 8080
```

The project uses Pandas `<3.0` and NumPy `<2.3` for reproducible Windows/Python 3.11 installation. Use `TRADING_MODE=paper`; never add exchange credentials to Git.

## Validation evidence

- Python: 17 tests passed.
- Python compilation: passed.
- Windows 11 PowerShell health checks: passed for OS, disk, Event Log, and Firewall.
- Backup and restoration: passed locally using temporary validation storage.
- Monitoring: `/api/health` returned actual memory/disk metrics and paper-trading status.
- ARM: five-resource structure validated locally.
- Terraform 1.17.3 with AzureRM 3.117.1: `fmt -check`, `init -backend=false`, and `validate` passed.
- Azure CLI 2.94.1: verified without `az login`.
- Bash/WSL and Docker Linux runtime: not validated because this Windows environment does not expose an operational WSL 2 distribution/engine.

## Hybrid Cloud Operations Dashboard

Run `python monitoring/server.py --port 8080` and open `http://localhost:8080/`. The dashboard exposes CPU, memory, disk, application health, infrastructure validation states, Terraform/ARM/Azure CLI status, administration status, backup/recovery, security/governance, and workload status. Azure Stack remains explicitly shown as not connected; no screenshot is included because no safe repository screenshot artifact was generated.

## Technology stack

| Area | Technologies |
|---|---|
| Cloud / architecture | Azure Stack Hub, hybrid cloud, Azure CLI |
| Infrastructure as Code | Terraform, AzureRM, ARM templates |
| Administration | PowerShell, Bash/Linux tooling, Windows administration concepts |
| Networking | VNet, subnet, NSG, public IP, NIC, VM |
| Operations | Monitoring, backup, recovery, troubleshooting, security |
| DevOps | Git, GitHub Actions, Docker configuration, CI validation |
| Application | Python, pytest, paper-trading workload |

## Repository structure

```text
infra/azurestack    Azure Stack Hub-oriented ARM definitions
infra/terraform     Terraform foundation and provider lock
monitoring          Local dashboard and /api/health server
scripts             PowerShell/Bash health, backup, and restore tooling
src/trading_bot     Application workload: trading, backtesting, risk, execution
tests               Unit and infrastructure/monitoring tests
.github/workflows   Safe CI validation workflow
```

## Documentation

[Architecture](ARCHITECTURE.md) · [Azure Stack guide](AZURE_STACK_GUIDE.md) · [Deployment](DEPLOYMENT_GUIDE.md) · [Security](SECURITY.md) · [Monitoring](MONITORING.md) · [Disaster recovery](DISASTER_RECOVERY.md) · [Troubleshooting](TROUBLESHOOTING.md) · [Linux administration](LINUX_ADMINISTRATION.md) · [Windows administration](WINDOWS_SERVER_ADMINISTRATION.md) · [Test report](TEST_REPORT.md) · [JD mapping](JD_KEYWORD_MAPPING.md) · [Interview preparation](INTERVIEW_PREPARATION.md)

## Honest boundaries

The repository contains Azure Stack-compatible definitions and operational guidance, not evidence of a live Azure Stack Hub deployment. Windows 11 testing is not Windows Server testing. Bash scripts are implemented and statically reviewed but not runtime-tested in WSL. Docker Desktop is installed, but Docker Compose build/runtime/network/restart tests remain blocked by the unavailable WSL-backed Linux engine. No paid cloud resources, Azure authentication, or real trades were used.

See [TEST_REPORT.md](TEST_REPORT.md), [JD_KEYWORD_MAPPING.md](JD_KEYWORD_MAPPING.md), and [SECURITY.md](SECURITY.md) for the evidence matrix and limitations.
