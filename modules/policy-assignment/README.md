# Management Group Policy Assignment Module

## Overview

A reusable Terraform module for assigning Azure Policy definitions and initiatives at management group scope.

## Features

- Management group-level policy assignments.
- Configurable policy parameters.
- Configurable enforcement mode.
- Support for individual policy definitions and initiatives.
- Non-enforcing deployment by default.

## Inputs

| Name | Type | Required |
|---|---|---|
| name | string | Yes |
| display_name | string | Yes |
| description | string | No |
| management_group_id | string | Yes |
| policy_definition_id | string | Yes |
| parameters | string | No |
| enforce | bool | No |

## Outputs

- id: Azure resource ID of the policy assignment.

## Design considerations

Policy enforcement is disabled by default to support controlled governance rollouts and compliance assessment.

Policies requiring managed identities and remediation permissions will be supported through future module enhancements.