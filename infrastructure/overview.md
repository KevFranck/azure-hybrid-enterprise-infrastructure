# Hybrid Enterprise Infrastructure - Architecture Overview

## 1. Purpose

This document describes the target architecture of the hybrid
enterprise infrastructure integrating an on-premises environment
with Microsoft Azure.

Status: Proposed architecture.

## 2. Design Objectives

- Secure hybrid connectivity.
- Centralized identity and access management.
- Network segmentation.
- Data protection and recovery.
- Infrastructure monitoring.
- Infrastructure automation.
- Cost optimization.

## 3. On-Premises Infrastructure

| Component                | Purpose                                                  |
| ------------------------ | -------------------------------------------------------- |
| Proxmox VE               | Virtualization platform                                  |
| Windows Server           | Windows infrastructure services                          |
| Active Directory         | Local identity management                                |
| DNS                      | Internal name resolution                                 |
| Red Hat Enterprise Linux | Linux infrastructure services                            |
| Cisco equipment          | Local networking                                         |
| Tailscale                | Existing remote access and potential hybrid connectivity |

## 4. Azure Environment

- Primary region: Canada Central
- Environment: Lab
- Subscription: Azure Free Account
- Deployment approach: Incremental
- Infrastructure as Code: Bicep

## 5. Network Addressing Plan

| Network                  | CIDR         | Purpose               |
| ------------------------ | ------------ | --------------------- |
| Azure VNet               | 10.20.0.0/16 | Main Azure network    |
| Management subnet        | 10.20.1.0/24 | Administration        |
| Application subnet       | 10.20.2.0/24 | Application workloads |
| Private endpoints subnet | 10.20.3.0/24 | Private PaaS access   |
| On-premises network      | TBD          | Local infrastructure  |

All address ranges must be validated before deployment.

## 6. Naming Convention

General pattern:

resource-type-project-purpose-environment-instance

Examples:

- rg-hybrid-network-lab
- rg-hybrid-compute-lab
- vnet-hybrid-lab
- snet-management
- snet-application
- nsg-management-lab
- vm-win-lab-01
- vm-linux-lab-01
- law-hybrid-lab
- rsv-hybrid-lab

Resource-specific naming restrictions must be respected.

## 7. Security Architecture

- Principle of least privilege.
- Role-based access control.
- Network segmentation using NSGs.
- Restricted administrative access.
- Private endpoints where appropriate.
- Managed identities.
- Secure secrets management.
- Centralized monitoring and logging.
- Backup and recovery.

## 8. Hybrid Connectivity

The final connectivity solution will be selected after
evaluating security, technical requirements and operational costs.

Potential solutions:

- Tailscale-based connectivity.
- Azure VPN Gateway.
- Site-to-site VPN.

## 9. Cost Optimization

- Use free-tier services where applicable.
- Deploy resources only when required.
- Select appropriate resource sizes.
- Configure budgets and cost alerts.
- Remove unused resources.
- Automate deployment and cleanup.

## 10. Implementation Status

- [x] GitHub repository initialized.
- [x] Repository structure created.
- [x] Gitignore configured.
- [x] Initial README created.
- [x] Preliminary architecture documented.
- [ ] Azure environment configured.
- [ ] Identity and governance implemented.
- [ ] Storage implemented.
- [ ] Azure networking implemented.
- [ ] Compute resources deployed.
- [ ] Hybrid connectivity established.
- [ ] Monitoring and backup configured.
- [ ] Infrastructure deployment automated.
- [ ] Final infrastructure validated.

## 11. Pending Design Decisions

- On-premises IP addressing.
- Hybrid connectivity method.
- Virtual machine sizes.
- Identity synchronization requirements.
- Backup retention policies.
- Monitoring configuration.
- Final cost estimation.
