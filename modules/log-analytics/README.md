# Log Analytics Module

## Overview

A reusable Terraform module for provisioning Azure Log
Analytics workspaces with configurable retention, ingestion
limits and standardised security settings.

## Features

- Configurable workspace pricing tier.
- Configurable log retention.
- Daily ingestion cap.
- Disabled local authentication.
- Standardised resource tagging.
- Workspace resource ID and customer ID outputs.

## Security

Microsoft Entra-based access is preferred over local
authentication.

Public network access is retained for the portfolio lab.
Production environments should assess Azure Monitor
Private Link Scope requirements.

## Cost considerations

Daily ingestion caps help manage ingestion volumes but
do not guarantee a maximum Azure bill.

## Dependencies

HashiCorp AzureRM provider v4.