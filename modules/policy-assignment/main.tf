resource "azurerm_management_group_policy_assignment" "this" {
  name                 = var.name
  display_name         = var.display_name
  description          = var.description
  management_group_id  = var.management_group_id
  policy_definition_id = var.policy_definition_id
  parameters           = var.parameters
  enforce              = var.enforce
}