# Security controls

- Paper trading only; no real exchange credentials or order path is enabled by default.
- Secrets belong in environment-specific secret stores or CI secret variables; `.env` is ignored and `.env.example` contains placeholders only.
- ARM secure parameters are used for passwords; never commit parameter values.
- NSG allows SSH only as an explicit demo rule; restrict source CIDR before deployment.
- Use RBAC with least privilege, separate operator and workload identities, rotate credentials, and audit deployments.
- Run dependency and secret scans in CI. Treat infrastructure validation as a release gate.
