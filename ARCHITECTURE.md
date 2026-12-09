# Technology Architecture

```mermaid
flowchart LR
  User[Operator / support team] --> CI[GitHub Actions]
  CI --> Test[Python / Bash / ARM / Terraform checks]
  Test --> IaC[ARM + Terraform]
  IaC --> Hub[Azure Stack Hub ARM endpoint]
  Hub --> RG[Resource group]
  RG --> VNet[VNet 10.20.0.0/16]
  VNet --> Subnet[Application subnet 10.20.1.0/24]
  Subnet --> NSG[NSG: explicit SSH rule]
  Subnet --> NIC[NIC + public IP]
  NIC --> VM[Linux VM workload]
  VM --> App[Paper-trading application]
  App --> Monitor[Local health API/dashboard]
  App --> Backup[Backup / restore workflow]
```

## Design

The trading/backtesting code is the application workload. Infrastructure automation provisions the boundary around it: resource group, compute, storage-backed OS disk, networking, security rules, and lifecycle artifacts. ARM is the Azure Stack Hub-oriented deployment contract; Terraform expresses the core hybrid-cloud foundation and is validated without apply.

Azure Stack Hub is treated as a hybrid-cloud target whose API surface depends on the Hub build, resource-provider registration, quota, marketplace image, and compatible API profile. IAM/RBAC should use separate operator and workload identities with least privilege. The current template uses a secure password parameter but its demo SSH rule must be restricted before any real deployment.

## Reliability and operations

Capacity planning starts with VM sizing, subnet address space, disk utilization, memory utilization, and workload growth. Horizontal scale, load balancing, high availability, and cross-site disaster recovery are architecture options requiring a real Hub/ASDK and operator-approved topology; they are not locally deployed claims. Monitoring uses a dependency-free local API with actual host metrics and an explicit `not_connected_local_simulation` Azure Stack state. Backup and restore scripts protect research data and are locally verified on Windows.

## Administration and security

PowerShell covers locally testable Windows 11 health checks; the documentation distinguishes Windows Server/AD exercises from desktop evidence. Bash scripts cover Linux administration patterns and are statically reviewed because WSL is unavailable in the current environment. CI validates code and IaC without credentials. Troubleshooting follows detect, isolate, contain, recover, validate, and document root cause.
