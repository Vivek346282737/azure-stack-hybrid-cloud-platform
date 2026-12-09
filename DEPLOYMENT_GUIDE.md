# Deployment guide

## Local

Create a virtual environment, install the package with `pip install -e .`, then run `pytest -q`. Start the dashboard with `python monitoring/server.py --port 8080`. Docker users can run `docker compose config` and, when a WSL-backed Docker engine is available, `docker compose up --build`.

## Azure Stack Hub

1. Confirm Hub build, quota, location, resource providers, API profile, and approved image aliases.
2. Store credentials outside Git; never put passwords in parameter files.
3. Validate and deploy `infra/azurestack/azuredeploy.json` through the Hub portal, Azure CLI, or PowerShell.
4. Run the health checks and record deployment IDs and rollback steps.

Terraform is a compatibility-reviewed scaffold. `terraform fmt -check`, `terraform init -backend=false`, and `terraform validate` passed locally with AzureRM 3.117.1. Only plan/apply against an approved Hub endpoint after provider compatibility is verified; no plan/apply was run and no cloud resources were provisioned.
