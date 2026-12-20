
# Hybrid Enterprise Cloud Infrastructure
# Module 01 - Azure Prerequisites
# Purpose: Create foundational Azure resource groups

$location = "canadacentral"

$groups = @(
    "rg-hybrid-network-lab",
    "rg-hybrid-compute-lab"
)

foreach ($group in $groups) {
    az group create `
        --name $group `
        --location $location `
        --tags Project=HybridEnterprise `
               Environment=Lab `
               ManagedBy=IT `
               Purpose=AZ104 `
               CostCenter=Training

    if ($LASTEXITCODE -ne 0) {
        throw "Failed to create resource group: $group"
    }
}

# Verify resource groups
az group list --output table
