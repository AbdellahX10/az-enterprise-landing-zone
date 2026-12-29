resource "azurerm_monitor_action_group" "platform_operations" {
  name                = "ag-${var.project_name}-platform-ops"
  resource_group_name = azurerm_resource_group.management.name

  short_name = "alzops"
  enabled    = true

  email_receiver {
    name                    = "PlatformOperations"
    email_address           = var.alert_email_address
    use_common_alert_schema = true
  }

  tags = local.common_tags
}