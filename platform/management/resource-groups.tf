resource "azurerm_resource_group" "management" {
  name     = local.management_resource_group_name
  location = var.location
  tags     = local.common_tags
}