resource "azurerm_policy_definition" "required_tag" {
  name                = "alz-require-resource-group-tag"
  policy_type         = "Custom"
  mode                = "All"
  display_name        = "Require a tag on resource groups"
  description         = "Audits or denies resource groups missing a required tag."
  management_group_id = data.azurerm_management_group.organisation.id

  metadata = jsonencode(local.policy_metadata)

  parameters = jsonencode({
    tagName = {
      type = "String"

      metadata = {
        displayName = "Tag name"
        description = "The name of the required tag."
      }
    }

    effect = {
      type = "String"

      allowedValues = [
        "Audit",
        "Deny",
        "Disabled"
      ]

      defaultValue = "Audit"
    }
  })

  policy_rule = jsonencode({
    if = {
      allOf = [
        {
          field  = "type"
          equals = "Microsoft.Resources/subscriptions/resourceGroups"
        },
        {
          field  = "[concat('tags[', parameters('tagName'), ']')]"
          exists = "false"
        }
      ]
    }

    then = {
      effect = "[parameters('effect')]"
    }
  })
}