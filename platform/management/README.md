# Platform Management

## Overview

This Terraform configuration implements the centralised monitoring and logging foundation for the Cloud&Co Azure Enterprise Landing Zone.

## Components

- Management resource group.
- Central Log Analytics workspace.
- Subscription Activity Log diagnostic settings.
- Platform operations action group.
- Resource group deletion alert.
- Azure RBAC assignment write alert.
- Azure RBAC assignment deletion alert.

## Architecture

Azure subscription Activity Logs are exported to a central Log Analytics workspace for operational analysis using KQL.

Activity log alert rules independently evaluate selected administrative operations and invoke a shared action group.

Future application landing zones will integrate with the central workspace using resource-specific diagnostic settings.

## Reusable modules

- log-analytics

## Deployment

1. Copy backend.hcl.example to backend.hcl.
2. Configure the existing Terraform state storage account.
3. Copy terraform.tfvars.example to terraform.tfvars.
4. Populate the subscription identifier and notification email address.
5. Run terraform init -backend-config="backend.hcl".
6. Run terraform validate.
7. Run terraform plan -out="management.tfplan".
8. Review the saved execution plan.
9. Run terraform apply "management.tfplan".

## State management

Management infrastructure is independently managed using management.tfstate.

## Security

Workspace local authentication is disabled.

Notification email addresses are treated as sensitive Terraform variables and excluded from committed variable files.

Public workspace network access is retained for the portfolio environment.

## Cost optimisation

- Consumption-based workspace pricing.
- 30-day workspace retention.
- Configurable daily ingestion cap.
- Activity log alerts rather than paid scheduled log-query alerts.
- Microsoft Sentinel excluded from the initial deployment.

## Validation

- Log Analytics workspace configuration.
- Subscription diagnostic settings.
- Action group configuration.
- Activity log alert rules.
- KQL queries.
- Controlled resource group deletion test.
- Email notification delivery.
- Terraform no-change plan.
- Azure Policy compliance.

## Limitations

The initial configuration focuses on subscription control-plane monitoring. Resource-specific logs, application performance monitoring and tenant-level identity monitoring require additional configuration.