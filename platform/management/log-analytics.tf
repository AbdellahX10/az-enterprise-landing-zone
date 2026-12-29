module "log_analytics" {
  source = "../../modules/log-analytics"

  name                = local.log_analytics_workspace_name
  resource_group_name = azurerm_resource_group.management.name
  location            = var.location

  sku               = "PerGB2018"
  retention_in_days = var.retention_in_days
  daily_quota_gb    = var.daily_quota_gb

  tags = local.common_tags
}