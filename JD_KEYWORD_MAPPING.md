# Accenture JD keyword mapping

Source: [official Accenture posting](https://www.accenture.com/in-en/careers/jobdetails?id=ATCI-5781497-S2073563_en), accessed 2026-12-09.

| Exact JD requirement / keyword | Implementation | Evidence | Status | Limitation |
|---|---|---|---|---|
| Design and deliver technology architecture | `ARCHITECTURE.md`, Mermaid flow | docs review | implemented and tested | design is local |
| Azure Stack / proficiency in Azure Stack | ARM template, Azure Stack guide | 5-resource JSON validation; Microsoft compatibility references | implemented but not environment-tested | no Hub/ASDK |
| Microsoft Windows Server Administration | PowerShell health/backup labs | Windows 11 execution passed; Server distinction documented | simulated | no Server VM |
| Linux | Bash health/backup labs | scripts present; syntax blocked by absent Bash/WSL | simulated | no Linux host |
| performance, capability, scalability | architecture decisions, health thresholds, VM sizing | docs/tests | documented only | no load test |
| cloud infrastructure / hybrid cloud environments | ARM/Terraform, hybrid flow | ARM validation; Terraform 1.17.3 fmt/init/validate passed | implemented but not environment-tested | no subscription |
| problem solving / attention to detail | runbook, failure paths, test suite | pytest/report | implemented and tested | incident drill local only |
| gather requirements / architectural solutions | deployment guide and decision records | docs review | documented only | no client engagement |
| documenting architectural designs and decisions | README, architecture, guides | file audit plus `git diff --check` passed | implemented and tested | — |
| build knowledge and support team / guidance | interview and administration guides | file audit | documented only | no team evidence |
| 0–2 years, 15 years education, Bengaluru | job metadata | source posting | documented only | personal qualification not inferred |
