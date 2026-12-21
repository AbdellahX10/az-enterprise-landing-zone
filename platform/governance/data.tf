data "azurerm_management_group" "organisation" {
  name = var.organisation_management_group_name
}

data "azurerm_policy_definition" "allowed_locations" {
  name = "e56962a6-4747-49cd-b67b-bf8b01975c4c"
}

data "azurerm_policy_definition" "secure_transfer" {
  name = "404c3081-a854-4457-ae30-26a93ef643f9"
}