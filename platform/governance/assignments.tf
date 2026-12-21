module "governance_baseline" {
  source = "../../modules/policy-assignment"

  name                 = "alz-governance"
  display_name         = "Cloud&Co Governance Baseline"
  description          = "Enterprise-wide Azure governance controls."
  management_group_id  = data.azurerm_management_group.organisation.id
  policy_definition_id = azurerm_management_group_policy_set_definition.baseline.id

  enforce = var.enforce_policies

  parameters = jsonencode({
    allowedLocations = {
      value = var.allowed_locations
    }
  })
}