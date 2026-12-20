# Subscription Organisation

## Overview

This Terraform configuration manages the association of Azure subscriptions with the enterprise management group hierarchy.

The configuration supports both single-subscription lab environments and multi-subscription enterprise environments.

## Design

The lab deployment uses a single Azure subscription associated with the Corp management group. Platform and workload resources are logically separated using resource groups.

The target enterprise architecture supports dedicated subscriptions for connectivity, management, identity and application workloads.

## Prerequisites

- Existing management group hierarchy.
- AzureRM provider v4.
- Appropriate management group and subscription permissions.
- Existing Azure Storage remote backend.

## Deployment

1. Copy backend.hcl.example to backend.hcl.
2. Configure the backend storage account.
3. Copy terraform.tfvars.example to terraform.tfvars.
4. Configure subscription associations.
5. Run terraform init -backend-config="backend.hcl".
6. Run terraform validate.
7. Run terraform plan.
8. Review inherited governance and access controls.
9. Run terraform apply.

## State management

Subscription associations are managed independently using subscriptions.tfstate.

## Limitations

An Azure subscription can only be associated with one management group at a time. The single-subscription lab does not provide the same isolation boundaries as the target multi-subscription enterprise architecture.