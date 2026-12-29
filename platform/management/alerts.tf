locals {
  activity_log_alerts = {
    resource-group-deletion = {
      description = "Detect successful resource group deletion."

      operation_name = (
        "Microsoft.Resources/subscriptions/resourceGroups/delete"
      )
    }

    role-assignment-write = {
      description = "Detect successful Azure RBAC assignment writes."

      operation_name = (
        "Microsoft.Authorization/roleAssignments/write"
      )
    }

    role-assignment-deletion = {
      description = "Detect successful Azure RBAC assignment deletion."

      operation_name = (
        "Microsoft.Authorization/roleAssignments/delete"
      )
    }
  }
}

resource "azurerm_monitor_activity_log_alert" "this" {
  for_each = local.activity_log_alerts

  name = "alert-${var.project_name}-${each.key}"

  resource_group_name = azurerm_resource_group.management.name

  location = "global"

  scopes = [
    local.subscription_resource_id
  ]

  description = each.value.description
  enabled     = true

  criteria {
    category       = "Administrative"
    operation_name = each.value.operation_name
    status         = "Succeeded"
  }

  action {
    action_group_id = (
      azurerm_monitor_action_group.platform_operations.id
    )
  }

  tags = local.common_tags
}