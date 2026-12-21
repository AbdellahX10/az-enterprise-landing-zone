# Platform Governance

## Overview

This Terraform configuration implements the Cloud&Co Azure governance baseline using Azure Policy definitions, initiatives and management group-level assignments.

## Governance controls

| Control | Policy type | Effect |
|---|---|---|
| Approved Azure regions | Built-in | Deny |
| Environment resource group tag | Custom | Audit |
| Owner resource group tag | Custom | Audit |
| CostCenter resource group tag | Custom | Audit |
| Secure storage transfer | Built-in | Audit |

## Architecture

The governance baseline is assigned at the organisational management group and inherited by descendant management groups and subscriptions.

A reusable custom policy definition is parameterised to support multiple required tags.

## Deployment

1. Configure backend.hcl.
2. Configure terraform.tfvars.
3. Run terraform init -backend-config="backend.hcl".
4. Run terraform validate.
5. Run terraform plan.
6. Review and apply the configuration.
7. Assess policy compliance.
8. Enable enforcement following validation.

## State management

Governance infrastructure is managed independently using governance.tfstate.

## Testing

Validation includes:

- Resource group deployments with missing and valid tags.
- Policy compliance evaluation.
- Denial of virtual network deployments in unapproved regions.
- Successful virtual network deployment in an approved region.
- Terraform no-change plan verification.

## Limitations

The initial baseline focuses on foundational governance controls. Advanced security policies, remediation identities, exemptions and diagnostic settings will be introduced in later phases.