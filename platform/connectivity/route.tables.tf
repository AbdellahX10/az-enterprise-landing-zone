resource "azurerm_route_table" "spokes" {
  for_each = var.spokes

  name = "rt-${var.project_name}-${each.key}"

  location            = var.location
  resource_group_name = azurerm_resource_group.spokes[each.key].name

  bgp_route_propagation_enabled = false

  tags = merge(local.common_tags, {
    Environment = each.value.environment
  })
}

resource "azurerm_subnet_route_table_association" "app" {
  for_each = var.spokes

  subnet_id = module.spokes[each.key].subnet_ids["snet-app"]

  route_table_id = azurerm_route_table.spokes[each.key].id
}