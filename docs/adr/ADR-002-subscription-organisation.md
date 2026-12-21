# ADR-002: Subscription Organisation

## Status

Accepted.

## Context

Cloud&Co requires separation between centralised platform infrastructure and application workloads.

The portfolio environment currently operates within the constraints of a personal Azure subscription.

## Decision

Implement Terraform-managed subscription associations using a map-based configuration.

The target enterprise architecture supports dedicated subscriptions for connectivity, management, identity and application workloads.

The lab environment uses a single subscription associated with the Corp management group, with resource group-level separation.

## Alternatives considered

- Multiple dedicated Azure subscriptions.
- Flat subscription structure without management groups.
- Manual subscription associations through Azure Portal.

## Benefits

- Repeatable subscription organisation.
- Support for future multi-subscription expansion.
- Centralised governance inheritance.
- Independent Terraform state management.

## Trade-offs

The single-subscription lab provides weaker isolation than the target enterprise architecture. Subscription-level billing, quota and access boundaries are shared across platform and workload resources.