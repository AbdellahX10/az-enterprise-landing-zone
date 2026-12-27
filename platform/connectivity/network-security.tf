module "spoke_app_nsg" {
  source   = "../../modules/network-security-group"
  for_each = var.spokes

  name = "nsg-${var.project_name}-${each.key}-app"

  location            = var.location
  resource_group_name = azurerm_resource_group.spokes[each.key].name

  security_rules = {
    DenyInternetInbound = {
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "Internet"
      destination_address_prefix = "*"
    }
  }

  tags = merge(local.common_tags, {
    Environment = each.value.environment
  })
}

resource "azurerm_subnet_network_security_group_association" "app" {
  for_each = var.spokes

  subnet_id = module.spokes[each.key].subnet_ids["snet-app"]

  network_security_group_id = module.spoke_app_nsg[each.key].id
}