# Hybrid Cloud Technology Architecture

```mermaid
flowchart LR
  User[Operator] --> CI[GitHub Actions]
  CI --> Validate[Lint / tests / IaC validation]
  Validate --> ARM[ARM or Terraform]
  ARM --> Hub[Azure Stack Hub ARM endpoint]
  Hub --> Net[VNet + subnet + NSG]
  Net --> VM[Linux workload VM]
  VM --> App[Paper trading workload]
  App --> Logs[Centralized local logs]
  Logs --> Dash[Monitoring dashboard]
```

The platform treats the trading application as a non-financial, paper-trading workload. The architecture separates application behavior from infrastructure lifecycle management and keeps cloud-specific APIs behind ARM/IaC boundaries. Azure Stack Hub is the primary target; public Azure is a comparison environment only.

Design decisions: least-privilege RBAC, private subnets by default, explicit NSG rules, stable API profiles, immutable containers, health checks, backups, and documented rollback. High availability and load balancing are represented in the design backlog but are not falsely claimed as deployed locally.
