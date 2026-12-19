# Platform Management Groups

## Overview

This Terraform configuration provisions the enterprise management group hierarchy for the CloudComputing Azure Enterprise Landing Zone.

The hierarchy provides the foundation for centralised governance, Azure Policy inheritance, subscription organisation and role-based access control.

## Architecture

The management group structure consists of:

- Organisation intermediate root.
- Platform.
  - Connectivity.
  - Management.
  - Identity.
- Landing Zones.
  - Corp.
  - Online.
- Sandbox.
- Decommissioned.

## Prerequisites

- Terraform 1.10 or later.
- Azure CLI authentication.
- AzureRM provider v4.
- Existing Azure Storage remote backend.
- Appropriate management group creation permissions.
- Storage Blob Data Contributor access to the Terraform backend.

## Deployment

1. Configure the backend with the existing Terraform state storage account.
2. Copy terraform.tfvars.example to terraform.tfvars.
3. Populate the required subscription and parent management group identifiers.
4. Run terraform init.
5. Run terraform validate.
6. Run terraform plan.
7. Review the proposed infrastructure changes.
8. Run terraform apply after approval.

## State management

This configuration maintains independent remote state using the management-groups.tfstate blob.

State isolation reduces deployment blast radius and enables independent platform infrastructure lifecycles.

## Governance

Azure Policy assignments and subscription associations will be implemented through subsequent platform configurations.

## Deployment status

Deployed and verified.