# Terraform compatibility

The configuration intentionally uses the `azurerm` provider only for resource types available in Azure Stack Hub. `terraform init` and `validate` are safe local checks; `plan/apply` require a configured subscription, endpoint, credentials, quota and a provider version verified against the target Hub. The provider's `environment` setting must be confirmed for the actual Azure Stack deployment; this repository does not claim a live Terraform apply.
