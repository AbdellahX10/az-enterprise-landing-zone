resource "azurerm_management_group_policy_set_definition" "baseline" {
  name                = local.initiative_name
  policy_type         = "Custom"
  display_name        = "Cloud&Co Governance Baseline"
  description         = "Baseline enterprise governance controls."
  management_group_id = data.azurerm_management_group.organisation.id

  metadata = jsonencode(
    merge(local.policy_metadata, {
      category = "Governance"
    })
  )

  parameters = jsonencode({
    allowedLocations = {
      type = "Array"

      metadata = {
        displayName = "Allowed Azure locations"
      }
    }
  })

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.allowed_locations.id
    reference_id         = "allowed-locations"

    parameter_values = jsonencode({
      listOfAllowedLocations = {
        value = "[parameters('allowedLocations')]"
      }
    })
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.secure_transfer.id
    reference_id         = "secure-storage-transfer"

    parameter_values = jsonencode({
      effect = {
        value = "Audit"
      }
    })
  }

  dynamic "policy_definition_reference" {
    for_each = var.required_tags

    content {
      policy_definition_id = azurerm_policy_definition.required_tag.id

      reference_id = "require-${lower(policy_definition_reference.value)}"

      parameter_values = jsonencode({
        tagName = {
          value = policy_definition_reference.value
        }

        effect = {
          value = "Audit"
        }
      })
    }
  }
}