# ADR-003: Azure Policy Governance Strategy

## Status

Accepted.

## Context

Cloud&Co requires consistent security, operational and resource deployment standards across its Azure environment.

Manual governance enforcement would introduce configuration drift and inconsistent compliance.

## Decision

Implement a management group-level Azure Policy initiative combining Microsoft built-in policies with reusable custom policy definitions.

The initial governance baseline includes:

- Approved Azure deployment regions.
- Required Environment, Owner and CostCenter resource group tags.
- Secure transport requirements for storage accounts.

Policy assignments will initially operate in non-enforcing mode to support compliance assessment. Enforcement will be enabled following validation.

## Alternatives considered

- Manual resource compliance reviews.
- Individual policy assignments.
- Immediate enforcement of all governance controls.
- Exclusively custom policy definitions.

## Benefits

- Centralised governance.
- Reduced administrative duplication.
- Consistent policy inheritance.
- Controlled governance rollout.
- Reusable Terraform implementation.

## Trade-offs

Incorrectly scoped or configured policies may disrupt resource deployments. Policy evaluation and compliance reporting are asynchronous.

The initial baseline does not implement automated remediation or the complete Microsoft Azure Landing Zone policy library.

## Validation

Governance controls will be tested through compliant and non-compliant resource deployments, Azure Policy compliance reports and Terraform state verification.