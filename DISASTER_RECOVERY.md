# Disaster recovery

Recovery objective: preserve paper-trading research data and restore a known-good container/configuration. Run `scripts/backup.sh` or `scripts/backup.ps1`, verify archive readability, retain copies outside the host, and periodically perform a restore drill. ARM/IaC is the rebuild source of truth. A real RPO/RTO, cross-site replication, and failover test require an Azure Stack Hub deployment and are therefore not claimed here.
