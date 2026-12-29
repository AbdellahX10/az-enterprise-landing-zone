resource "azurerm_monitor_diagnostic_setting" "subscription" {
  name = "diag-${var.project_name}-subscription"

  target_resource_id = local.subscription_resource_id

  log_analytics_workspace_id = module.log_analytics.id

  dynamic "enabled_log" {
    for_each = toset([
      "Administrative",
      "Security",
      "ServiceHealth",
      "Alert",
      "Recommendation",
      "Policy",
      "Autoscale",
      "ResourceHealth"
    ])

    content {
      category = enabled_log.value
    }
  }
}