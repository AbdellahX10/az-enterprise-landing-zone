# Network Security Group Module

## Overview

A reusable Terraform module for provisioning Azure Network Security Groups and configurable security rules.

## Features

- Map-based security rule configuration.
- Inbound and outbound traffic filtering.
- Configurable priorities, protocols, ports and address prefixes.
- Standardised resource tagging.

## Design considerations

Security rules are managed independently from the NSG resource.

Azure evaluates security rules in priority order, with lower numerical priorities evaluated first.

Subnet associations are managed by the consuming Terraform configuration.

The initial implementation supports single address and port prefixes per rule. More advanced rule configurations can be introduced when required.