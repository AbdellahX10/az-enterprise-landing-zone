locals {
  common_tags = merge(var.tags, {
    Project     = "Azure-Enterprise-Landing-Zone"
    ManagedBy   = "Terraform"
    Owner       = "PlatformTeam"
    CostCenter  = "IT"
    Environment = "Platform"
  })

  management_resource_group_name = (
    "rg-${var.project_name}-management-${var.location}"
  )

  log_analytics_workspace_name = (
    "law-${var.project_name}-management-${var.location}"
  )

  subscription_resource_id = (
    "/subscriptions/${var.subscription_id}"
  )
}