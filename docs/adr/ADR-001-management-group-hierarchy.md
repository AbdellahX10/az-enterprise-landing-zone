# ADR-001: Azure Management Group Hierarchy

## Status

Accepted.

## Context

CloudComputing requires a scalable Azure platform capable of supporting multiple business workloads while maintaining consistent governance, security and operational standards.

Managing governance independently at subscription level would introduce configuration duplication, operational overhead and an increased risk of inconsistent policy enforcement.

## Decision

Implement a hierarchical Azure Management Group structure aligned with the Microsoft Cloud Adoption Framework and Azure Landing Zone design principles.

The hierarchy separates centralised platform services from application landing zones, sandbox environments and subscriptions awaiting decommissioning.

An intermediate organisational root management group will be established beneath an approved parent management group to provide a dedicated governance boundary.

## Alternatives considered

### Flat subscription structure

Simpler to implement initially but introduces governance duplication and becomes increasingly difficult to manage at scale.

### Business department-based hierarchy

Provides organisational alignment but may introduce unnecessary hierarchy depth and couple infrastructure governance to changing business structures.

### Microsoft Azure Landing Zone IaC Accelerator

Provides a supported, standardised implementation suitable for production environments. A custom Terraform implementation has been selected for this portfolio project to demonstrate the underlying infrastructure and governance concepts.

## Benefits

- Centralised policy enforcement.
- Hierarchical RBAC inheritance.
- Separation of platform and application responsibilities.
- Improved governance consistency.
- Scalable subscription organisation.
- Reduced administrative duplication.

## Trade-offs

- Requires appropriate tenant-level or delegated management group permissions.
- Incorrectly scoped policies may affect multiple subscriptions.
- Changes to the hierarchy require careful governance and impact assessment.

## Implementation

The hierarchy will be provisioned using reusable Terraform modules, map-based configuration and dedicated remote Terraform state.

## References

- Microsoft Cloud Adoption Framework.
- Azure Landing Zone design principles.
- Azure Management Groups documentation.