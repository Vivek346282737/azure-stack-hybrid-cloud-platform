# Azure Stack Hub guide

Microsoft documents that Azure Stack Hub uses API profiles and that `yyyy-mm-dd-hybrid` profiles are intended for multi-cloud compatibility; `latest` public Azure APIs are not compatible by default. Confirm the Hub build with its operator, select the supported profile, register required resource providers, and use the Hub Resource Manager endpoint (ASDK example: `https://management.local.azurestack.external/`).

Local validation: `python -m json.tool infra/azurestack/azuredeploy.json`. Connected deployment requires an operator-owned subscription, quota, service principal, endpoint, and secret store. Use `az cloud register`/`az cloud update --profile 2020-09-01-hybrid` only after confirming the supported profile. See Microsoft Learn: Azure Stack version profiles and ARM templates.
