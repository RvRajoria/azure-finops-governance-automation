# Azure FinOps, Governance & Observability Automation

[![Azure Policy](https://img.shields.io/badge/Azure_Policy-Governance-0078D4?style=for-the-badge&logo=microsoft-azure&logoColor=white)](https://azure.microsoft.com/)
[![PowerShell](https://img.shields.io/badge/PowerShell-7.4-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](https://learn.microsoft.com/powershell/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

Production-ready **Azure Policy** definitions and **FinOps / Observability** automation runbooks for governing multi-region 3-tier Azure environments (Subnets, NSGs, Key Vault, Storage Accounts, and Frontend/Backend/Database VMs).

## Governance & Automation Flow

```mermaid
flowchart LR
    P[Azure Policy] -->|Enforce| S[Subnets & NSGs]
    P -->|Audit| KV[Azure Key Vault & Storage]
    R[PowerShell Runbooks] -->|Schedule| VM[Non-Prod 3-Tier VMs]
    M[Azure Monitor] -->|Alert| OPS[DevSecOps Team]
```

## Repository Structure

```text
azure-finops-governance-automation/
├── policies/
│   └── require-nsg-on-subnets.json   # Deny subnets without NSG (excluding Bastion/Gateway)
├── runbooks/
│   └── auto-shutdown-nonprod-vms.ps1 # Automated FinOps VM deallocation
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```powershell
.\runbooks\auto-shutdown-nonprod-vms.ps1 -ResourceGroupName "rg-india-nonprod"
```
