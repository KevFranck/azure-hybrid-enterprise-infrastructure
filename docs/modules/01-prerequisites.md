# Module 01 - Azure Administrator Prerequisites

## 1. Objectives

- Understand Azure architecture and resource hierarchy.
- Navigate and administer resources using Azure Portal.
- Understand Azure regions and Availability Zones.
- Understand Azure Resource Manager and resource providers.
- Create and organize resource groups.
- Use Azure CLI, Azure PowerShell, and Cloud Shell.
- Understand Azure billing and budget management.

## 2. Azure Resource Hierarchy

```mermaid
flowchart TD
    T[Microsoft Entra ID Tenant]
    T --> ROOT[Tenant Root Group]
    ROOT --> MG[Certification Management Group]
    MG --> SUB[Azure Subscription]
    SUB --> NET[Network Resource Group]
    SUB --> COMP[Compute Resource Group]
    SUB --> STO[Storage Resource Group]
    SUB --> MON[Monitoring Resource Group]
```

Azure management scopes:

1. Management Group
2. Subscription
3. Resource Group
4. Resource

Microsoft Entra ID provides the associated identity context.

Azure RBAC permissions and policies can be inherited from higher scopes.

## 3. Regional Architecture

| Setting          | Value          |
| ---------------- | -------------- |
| Geography        | Canada         |
| Primary region   | Canada Central |
| Secondary region | Canada East    |
| Environment      | Lab            |

Canada Central was selected as the primary deployment region.

Multi-zone and multi-region architectures will be explored in subsequent modules.

## 4. Azure Resource Manager

Azure Resource Manager provides the management layer for Azure resources.

Key concepts studied:

- Control plane and data plane.
- Resource providers.
- Role-based access control.
- Azure Policy.
- ARM templates.
- Bicep.

## 5. Resource Group Deployment

| Resource Group           | Deployment Method | Status    |
| ------------------------ | ----------------- | --------- |
| rg-hybrid-network-lab    | Azure Portal      | Completed |
| rg-hybrid-compute-lab    | Azure CLI         | Completed |
| rg-hybrid-storage-lab    | Azure PowerShell  | Completed |
| rg-hybrid-monitoring-lab | Azure Cloud Shell | Completed |

All resource groups use Canada Central as their metadata location.

## 6. Resource Tagging

| Tag         | Value            |
| ----------- | ---------------- |
| Project     | HybridEnterprise |
| Environment | Lab              |
| ManagedBy   | IT               |
| Purpose     | AZ104            |
| CostCenter  | Training         |

Tags support resource identification, governance,
and cost management.

Resource groups do not automatically propagate
their tags to resources.

## 7. Azure Administration Tools

### Azure CLI

```bash
az version
az login
az group list --output table
```

### Azure PowerShell

```powershell
Connect-AzAccount

Get-AzResourceGroup |
    Format-Table ResourceGroupName, Location
```

### Azure Cloud Shell

An ephemeral Bash session was selected to avoid
persistent storage requirements.

```bash
az group list --output table
```

## 8. Automation Scripts

- scripts/azure-cli/create-resource-groups.ps1
- scripts/powershell/create-storage-resource-group.ps1
- scripts/bash/create-monitoring-resource-group.sh

These scripts support repeatable infrastructure deployment.

## 9. Cost Management

Target monthly budget: 20 CAD.

Planned alert thresholds:

- Actual cost: 50%.
- Actual cost: 80%.
- Actual cost: 100%.
- Forecasted cost: 100%.

Azure budgets do not automatically stop resources.

See: [Budget Strategy](../../cost-management/budget-strategy.md)

## 10. Security and Privacy

- No credentials or secrets in source control.
- No tenant or subscription IDs in documentation.
- No screenshots.
- No personal account information.
- Validation based on sanitized command outputs.
- Principle of least privilege.

## 11. Validation

- [x] Azure Portal navigation.
- [x] Subscription access.
- [x] Management group hierarchy.
- [x] Azure region exploration.
- [x] Resource provider exploration.
- [x] Azure CLI authentication.
- [x] Azure PowerShell authentication.
- [x] Cloud Shell initialization.
- [x] Four project resource groups created.
- [ ] Budget configuration verified.
- [ ] Module knowledge assessment passed.

## 12. Cleanup

Project resource groups are retained for
subsequent modules.

No virtual machines or other paid workloads
were deployed as part of this module.

## 13. References

- https://learn.microsoft.com/azure/azure-resource-manager/
- https://learn.microsoft.com/cli/azure/
- https://learn.microsoft.com/powershell/azure/
- https://learn.microsoft.com/azure/cloud-shell/
- https://learn.microsoft.com/azure/cost-management-billing/
