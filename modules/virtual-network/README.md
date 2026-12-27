# Virtual Network Module

## Overview

A reusable Terraform module for provisioning Azure virtual networks and independently managed subnets.

## Features

- Configurable virtual network address spaces.
- Map-based subnet provisioning.
- Configurable private endpoint network policies.
- Standardised resource tagging.
- Subnet resource ID outputs.

## Design considerations

Subnets are managed as standalone Terraform resources to support independent subnet configuration and downstream resource associations.

Address spaces must not overlap with connected virtual networks or relevant on-premises networks.

## Outputs

- id
- name
- resource_group_name
- address_space
- subnet_ids

## Dependencies

HashiCorp AzureRM provider v4.