output "custom_policy_definition_id" {
  description = "Resource ID of the custom tag policy."
  value       = azurerm_policy_definition.required_tag.id
}

output "governance_initiative_id" {
  description = "Resource ID of the governance initiative."
  value       = azurerm_management_group_policy_set_definition.baseline.id
}

output "governance_assignment_id" {
  description = "Resource ID of the governance assignment."
  value       = module.governance_baseline.id
}