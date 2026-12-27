# ADR-004: Hub-and-Spoke Network Architecture

## Status

Proposed — update to Accepted following deployment verification.

## Context

Cloud&Co requires a scalable Azure networking architecture that separates application workloads while supporting centralised connectivity, security and shared network services.

Independent workload networks without a common connectivity architecture would introduce operational complexity and duplication of shared infrastructure.

## Decision

Implement a regional hub-and-spoke network topology in UK South.

The hub virtual network provides the foundation for shared connectivity services, including future firewall, gateway and Bastion deployments.

Development and production workloads are allocated independent spoke virtual networks.

Bidirectional VNet peering connects each spoke to the hub.

Private DNS zones are managed centrally and linked to the participating virtual networks.

## Alternatives considered

### Flat virtual network

Simpler to implement but provides weaker workload separation and limited independent network lifecycles.

### Full-mesh VNet peering

Provides direct connectivity between networks but introduces increasing operational complexity as the number of networks grows.

### Azure Virtual WAN

Provides managed large-scale connectivity and routing capabilities but introduces additional cost and complexity beyond the requirements of the initial portfolio environment.

## Benefits

- Scalable network topology.
- Separation of development and production networks.
- Centralised shared network services.
- Reusable Terraform networking modules.
- Consistent IP address allocation.
- Support for future hybrid connectivity and traffic inspection.

## Trade-offs

- VNet peering is non-transitive.
- Centralised routing requires additional routing infrastructure.
- The single-subscription lab provides weaker administrative isolation than the target enterprise architecture.
- Paid networking appliances introduce significant operational costs.

## Cost optimisation

Azure Firewall, Bastion and VPN Gateway are not deployed in the initial lab configuration.

Dedicated subnets are reserved for future deployments.

## Validation

Validate virtual network address spaces, subnet configuration, peering status, NSG associations, route table associations, private DNS links and Terraform state consistency.

Data-plane connectivity and DNS resolution testing will be completed during the workload deployment phase.