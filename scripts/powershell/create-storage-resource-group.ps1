
# Hybrid Enterprise Cloud Infrastructure
# Module 01 - Azure Prerequisites
# Purpose: Create the storage resource group
# Prerequisite: Authenticated Azure PowerShell session

$ErrorActionPreference = "Stop"

$tags = @{
    Project     = "HybridEnterprise"
    Environment = "Lab"
    ManagedBy   = "IT"
    Purpose     = "AZ104"
    CostCenter  = "Training"
}

New-AzResourceGroup `
    -Name "rg-hybrid-storage-lab" `
    -Location "canadacentral" `
    -Tag $tags

Get-AzResourceGroup -Name "rg-hybrid-storage-lab"
