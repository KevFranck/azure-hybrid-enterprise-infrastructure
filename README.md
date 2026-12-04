# Hybrid Enterprise Cloud Infrastructure

## Project Overview

This project focuses on designing, deploying, securing, and managing a hybrid enterprise IT infrastructure integrating an on-premises environment with Microsoft Azure.

The infrastructure simulates a small-to-medium-sized enterprise progressively extending its existing IT services to the cloud while maintaining security, availability, scalability, and cost efficiency.

The project is also aligned with the Microsoft Azure Administrator Associate (AZ-104) certification objectives.

## Business Context

A Canadian small-to-medium-sized enterprise wants to modernize its IT infrastructure by adopting a hybrid cloud architecture.

The organization needs to:

- Maintain its existing on-premises infrastructure.
- Extend its IT services to Microsoft Azure.
- Centralize identity and access management.
- Establish secure hybrid network connectivity.
- Protect corporate applications and data.
- Implement monitoring, backup, and disaster recovery.
- Automate infrastructure deployment.
- Optimize operational costs.

## Project Objectives

- Design a secure hybrid cloud architecture.
- Administer Microsoft Azure resources.
- Manage identities and access permissions.
- Implement network segmentation and security.
- Deploy and manage Windows and Linux servers.
- Configure cloud storage and data protection.
- Implement monitoring and alerting.
- Automate infrastructure using Infrastructure as Code.
- Document deployment and troubleshooting procedures.

## Technologies

### On-Premises Infrastructure

- Proxmox Virtual Environment
- Windows Server
- Active Directory Domain Services
- DNS
- Red Hat Enterprise Linux
- Cisco Networking
- Tailscale

### Microsoft Azure

- Microsoft Entra ID
- Azure Role-Based Access Control (RBAC)
- Azure Policy
- Azure Virtual Network
- Network Security Groups
- Azure Virtual Machines
- Azure Storage
- Azure App Service
- Azure Key Vault
- Azure Monitor
- Log Analytics
- Azure Backup
- Azure Cost Management

### Automation and Infrastructure as Code

- Azure CLI
- Azure PowerShell
- Bicep
- ARM Templates
- Bash
- Git and GitHub

## Architecture

The target architecture consists of an on-premises infrastructure connected to Microsoft Azure through secure hybrid connectivity.

```mermaid
flowchart TB
    subgraph Local["On-Premises Infrastructure"]
        PVE["Proxmox VE"]
        WIN["Windows Server"]
        RHEL["Red Hat Enterprise Linux"]
        LAN["Local Network"]

        PVE --> WIN
        PVE --> RHEL
        WIN --> LAN
        RHEL --> LAN
    end

    LAN <-->|Secure Hybrid Connectivity| VNET

    subgraph Azure["Microsoft Azure"]
        ENTRA["Microsoft Entra ID"]
        GOV["RBAC and Azure Policy"]
        VNET["Azure Virtual Network"]
        NSG["Network Security Groups"]
        VM["Azure Virtual Machines"]
        STORAGE["Azure Storage"]
        APP["Azure App Service"]
        KV["Azure Key Vault"]
        MON["Azure Monitor"]
        BACKUP["Azure Backup"]

        ENTRA --> GOV
        VNET --> NSG
        NSG --> VM
        VM --> STORAGE
        VM --> KV
        VM --> MON
        VM --> BACKUP
        APP --> MON
    end
```

> This diagram represents the target architecture.
> Components will be implemented progressively.

## AZ-104 Learning Roadmap

| Module | Domain                                | Status      |
| ------ | ------------------------------------- | ----------- |
| 01     | Azure Prerequisites                   | In progress |
| 02     | Identity and Governance               | Planned     |
| 03     | Azure Storage                         | Planned     |
| 04     | Virtual Networking                    | Planned     |
| 05     | Azure Compute Resources               | Planned     |
| 06     | Monitoring and Backup                 | Planned     |
| 07     | Automation and Infrastructure as Code | Planned     |
| 08     | Final Assessment and Validation       | Planned     |

## Repository Structure

| Directory        | Description                                |
| ---------------- | ------------------------------------------ |
| docs/            | Technical documentation and hands-on labs  |
| architecture/    | Architecture diagrams and design decisions |
| infrastructure/  | Azure and on-premises infrastructure       |
| scripts/         | Administration and automation scripts      |
| screenshots/     | Implementation and validation evidence     |
| troubleshooting/ | Issues, diagnostics, and solutions         |
| cost-management/ | Budget and cost optimization               |
| tests/           | Infrastructure validation tests            |

## Security Principles

- Principle of least privilege
- Role-based access control
- Network segmentation
- Secure remote access
- Managed identities
- Secure secrets management
- Centralized monitoring
- Data protection and recovery
- No credentials or secrets stored in source control

## Cost Management

The infrastructure is designed as a cost-conscious learning environment.

Cost optimization strategies include:

- Azure budgets and cost alerts.
- Free-tier services where applicable.
- Right-sized virtual machines.
- Temporary resource deployments.
- Automated resource cleanup.
- Reusable infrastructure templates.

## Project Status

Development in progress.

The infrastructure will be implemented, tested, and documented incrementally.

## References

- [Microsoft Azure Documentation](https://learn.microsoft.com/azure/)
- [AZ-104 Study Guide](https://learn.microsoft.com/credentials/certifications/resources/study-guides/az-104)
- [Microsoft Learn](https://learn.microsoft.com/training/)
- [Proxmox Documentation](https://pve.proxmox.com/pve-docs/)
