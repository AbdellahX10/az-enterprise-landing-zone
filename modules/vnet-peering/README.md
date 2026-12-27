# Virtual Network Peering Module

## Overview

A reusable Terraform module for provisioning directional Azure virtual network peering.

## Features

- Configurable local and remote virtual networks.
- Virtual network access.
- Optional forwarded traffic.
- Optional gateway transit and remote gateway usage.

## Design considerations

Two directional peering resources are required to establish bidirectional connectivity.

Connected virtual network address spaces must not overlap.

Virtual network peering is non-transitive.

Gateway transit is disabled by default and should only be enabled when the appropriate gateway infrastructure is available.