data "azurerm_management_group" "target" {
  for_each = var.subscription_associations

  name = each.value.management_group_name
}

resource "azurerm_management_group_subscription_association" "this" {
  for_each = var.subscription_associations

  management_group_id = data.azurerm_management_group.target[each.key].id

  subscription_id = "/subscriptions/${each.value.subscription_id}"
}