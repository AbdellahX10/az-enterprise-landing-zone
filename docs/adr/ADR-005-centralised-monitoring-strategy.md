# ADR-005: Centralised Monitoring and Logging Strategy

## Status

Proposed — update to Accepted following deployment and validation.

## Context

Cloud&Co requires consistent operational visibility across its Azure platform and application landing zones.

Without centralised monitoring, infrastructure teams would need to investigate operational events independently across individual resources and subscriptions, increasing incident response complexity.

## Decision

Implement a centralised Azure Monitor architecture using a Log Analytics workspace deployed in UK South.

Subscription Activity Logs are exported to the central workspace using diagnostic settings.

Activity log alert rules detect successful resource group deletion and Azure RBAC assignment changes.

A shared platform operations action group provides email notifications.

Future workload resources will integrate with the central workspace through resource-specific diagnostic settings.

## Alternatives considered

### Independent monitoring workspaces

Provides stronger separation between workloads but introduces additional operational complexity and fragmented visibility.

### Microsoft Sentinel

Provides advanced security analytics and incident management but introduces additional cost and complexity beyond the initial lab requirements.

### External monitoring platform

Could provide cross-cloud monitoring capabilities but introduces additional integration and operational dependencies.

## Benefits

- Centralised operational visibility.
- Consistent log retention configuration.
- Cross-resource analysis using KQL.
- Infrastructure change detection.
- Reusable Terraform monitoring components.
- Foundation for future application monitoring.

## Security considerations

Workspace local authentication is disabled.

Public network connectivity is retained for the portfolio lab. Production environments should evaluate Azure Monitor Private Link Scope and stricter access boundaries.

## Cost optimisation

The workspace uses consumption-based pricing, 30-day retention and a configurable daily ingestion cap.

The ingestion cap is not a guaranteed spending limit and must be reviewed against operational requirements.

Microsoft Sentinel and advanced paid monitoring capabilities are excluded from the initial deployment.

## Trade-offs

The single-subscription lab does not provide the administrative isolation of a dedicated enterprise Management subscription.

Subscription Activity Logs provide control-plane visibility but do not replace resource-specific data-plane logging or tenant-level identity monitoring.

## Validation

Validate workspace configuration, diagnostic settings, alert rules, action group configuration and Terraform state consistency.

Perform a controlled temporary resource group deletion to verify activity log collection and email alert delivery.

Record any alert rules that have not yet been tested end to end.