# Azure Stack Hub infrastructure

This directory contains Azure Stack Hub-oriented IaC. Templates use stable ARM API versions and are designed for validation or deployment against an Azure Stack Hub/ASDK endpoint after the operator confirms the target build and quota. No Azure resources are provisioned by local tests.

Compatibility rule: select a supported `yyyy-mm-dd-hybrid` API profile for the target Hub build; do not replace versions with `latest` without checking the Hub resource providers.
