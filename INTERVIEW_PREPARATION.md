# Interview preparation

**Why Azure Stack Hub?** It enables a hybrid operating model where workloads and ARM automation can be designed for connected or constrained environments; compatibility depends on the Hub build and API profile.

**How did you avoid unsupported services?** The implementation stays with core Compute, Network and Storage-oriented ARM resources, uses stable versions, and labels live deployment as environment-dependent.

**How do you secure the design?** Least-privilege RBAC, secret separation, secure parameters, NSG segmentation, restricted SSH, immutable containers and recovery validation.

**How do you troubleshoot?** Start with health signals and deployment operations, isolate network/identity/quota/configuration causes, preserve evidence, roll back to IaC, then document root cause and corrective action.

**What is proven locally?** Seventeen Python tests, Python compilation, ARM structure, Terraform validation, Windows 11 PowerShell checks, monitoring API metrics, and backup/restore. Bash is statically reviewed but not runtime-tested; a Windows desktop is not evidence of Windows Server, Docker Linux runtime, or Azure Stack Hub execution.
