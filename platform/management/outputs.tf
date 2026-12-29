output "management_resource_group_name" {
  description = "Management resource group name."
  value       = azurerm_resource_group.management.name
}

output "log_analytics_workspace_id" {
  description = "Log Analytics workspace resource ID."
  value       = module.log_analytics.id
}

output "log_analytics_workspace_name" {
  description = "Log Analytics workspace name."
  value       = module.log_analytics.name
}

output "log_analytics_customer_id" {
  description = "Log Analytics workspace customer ID."
  value       = module.log_analytics.workspace_id
}

output "action_group_id" {
  description = "Platform operations action group resource ID."
  value       = azurerm_monitor_action_group.platform_operations.id
}

output "activity_log_alert_ids" {
  description = "Map of activity log alert resource IDs."

  value = {
    for key, alert in azurerm_monitor_activity_log_alert.this :
    key => alert.id
  }
}