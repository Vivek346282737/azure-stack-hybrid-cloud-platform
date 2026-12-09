# Troubleshooting runbook

| Symptom | Checks | Action |
|---|---|---|
| IaC API error | Hub build, profile, provider registration | use supported `*-hybrid` profile and resource API versions |
| VM unavailable | NIC, NSG, route, quota | inspect deployment operations and rollback the resource group |
| Container unhealthy | `docker compose logs`, mount permissions | fix configuration, rebuild immutable image, restart |
| High disk/memory | health scripts and logs | rotate/archive logs, scale only after capacity review |
| Failed deployment | preserve logs and deployment ID | redeploy last known-good commit; do not hand-edit production |
