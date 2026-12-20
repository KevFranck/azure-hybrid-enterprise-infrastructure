#!/usr/bin/env bash

# Hybrid Enterprise Cloud Infrastructure
# Module 01 - Azure Prerequisites
# Purpose: Create the monitoring resource group

set -euo pipefail

az group create \
  --name rg-hybrid-monitoring-lab \
  --location canadacentral \
  --tags Project=HybridEnterprise \
         Environment=Lab \
         ManagedBy=IT \
         Purpose=AZ104 \
         CostCenter=Training

# Verify deployment
az group show \
  --name rg-hybrid-monitoring-lab \
  --output table
