# Platform Connectivity

## Overview

This Terraform configuration implements the Cloud&Co hub-and-spoke network architecture in Azure UK South.

## Components

- Hub virtual network.
- Development and production spoke virtual networks.
- Eight network subnets.
- Bidirectional virtual network peering.
- Application subnet Network Security Groups.
- Spoke route tables.
- Centralised Azure Private DNS zones.
- Private DNS virtual network links.

## Reusable modules

- virtual-network
- network-security-group
- vnet-peering

## Deployment

1. Copy backend.hcl.example to backend.hcl.
2. Configure the existing Terraform state storage account.
3. Copy terraform.tfvars.example to terraform.tfvars.
4. Populate the required subscription identifier.
5. Run terraform init -backend-config="backend.hcl".
6. Run terraform validate.
7. Run terraform plan -out=connectivity.tfplan.
8. Review the saved execution plan.
9. Run terraform apply -parallelism=1 connectivity.tfplan.

## State management

Connectivity infrastructure is managed independently using connectivity.tfstate.

## Security

Application subnets use Network Security Groups to establish foundational traffic filtering.

Development and production spokes are not directly peered.

The initial implementation does not provide centralised traffic inspection or a complete workload security baseline.

## Cost optimisation

Paid networking appliances are excluded from the initial deployment. Dedicated subnets are reserved for future implementation.

Private DNS zones and network traffic may incur charges.

## Validation

- Virtual network and subnet configuration.
- Connected VNet peering status.
- NSG and route table associations.
- Private DNS virtual network links.
- Azure Policy compliance.
- Terraform no-change plan.

Data-plane connectivity testing will be completed during subsequent workload deployments.