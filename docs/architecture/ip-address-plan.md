# Azure Landing Zone IP Address Plan

## Region

UK South

## Virtual network allocation

| Network | Address space | Purpose |
|---|---|---|
| Hub | 10.0.0.0/16 | Shared connectivity |
| Development | 10.1.0.0/16 | Development workloads |
| Production | 10.2.0.0/16 | Production workloads |

## Hub subnets

| Subnet | Address prefix |
|---|---|
| AzureFirewallSubnet | 10.0.0.0/26 |
| AzureBastionSubnet | 10.0.1.0/26 |
| GatewaySubnet | 10.0.2.0/27 |
| snet-shared-services | 10.0.3.0/24 |

## Development subnets

| Subnet | Address prefix |
|---|---|
| snet-app | 10.1.1.0/24 |
| snet-private-endpoints | 10.1.2.0/24 |

## Production subnets

| Subnet | Address prefix |
|---|---|
| snet-app | 10.2.1.0/24 |
| snet-private-endpoints | 10.2.2.0/24 |

## Design principles

- Non-overlapping virtual network address spaces.
- Dedicated address allocations for shared network services.
- Separation of application and private endpoint subnets.
- Capacity for future workload expansion.
- Address space validation before introducing hybrid connectivity.

The address ranges are illustrative lab allocations. Production deployments require coordination with enterprise IP address management and existing on-premises network ranges.