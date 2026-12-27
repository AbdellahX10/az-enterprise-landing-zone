locals {
  common_tags = merge(var.tags, {
    Project    = "Azure-Enterprise-Landing-Zone"
    ManagedBy  = "Terraform"
    Owner      = "PlatformTeam"
    CostCenter = "IT"
  })

  platform_tags = merge(local.common_tags, {
    Environment = "Platform"
  })

  hub_resource_group_name = (
    "rg-${var.project_name}-connectivity-${var.location}"
  )

  dns_resource_group_name = (
    "rg-${var.project_name}-dns-${var.location}"
  )
}