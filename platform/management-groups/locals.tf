locals {
  root_management_groups = {
    platform       = "Platform"
    landing-zones  = "Landing Zones"
    sandbox        = "Sandbox"
    decommissioned = "Decommissioned"
  }

  platform_management_groups = {
    connectivity = "Connectivity"
    management   = "Management"
    identity     = "Identity"
  }

  workload_management_groups = {
    corp   = "Corp"
    online = "Online"
  }
}