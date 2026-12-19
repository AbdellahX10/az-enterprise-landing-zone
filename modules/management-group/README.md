# Management Group Module

## Overview

A reusable Terraform module for provisioning Azure Management Groups within a hierarchical enterprise governance structure.

The module supports configurable management group identifiers, display names and parent management group associations.

## Inputs

| Name | Description | Type | Required |
|---|---|---|---|
| name | Unique management group identifier | string | Yes |
| display_name | Human-readable management group name | string | Yes |
| parent_management_group_id | Resource ID of the parent management group | string | Yes |

## Outputs

| Name | Description |
|---|---|
| id | Azure resource ID of the management group |
| name | Unique management group identifier |
| display_name | Management group display name |

## Design considerations

- Supports hierarchical Azure governance.
- Promotes reusable infrastructure as code.
- Separates resource implementation from platform configuration.
- Supports management group-level Azure Policy and RBAC inheritance.

## Dependencies

- HashiCorp AzureRM provider v4.
- An existing parent management group.
- Appropriate Azure management group permissions.