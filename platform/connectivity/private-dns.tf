resource "azurerm_private_dns_zone" "this" {
  for_each = var.private_dns_zones

  name                = each.value
  resource_group_name = azurerm_resource_group.dns.name
  tags                = local.platform_tags
}

locals {
  dns_vnet_ids = merge(
    {
      hub = module.hub.id
    },
    {
      for key, spoke in module.spokes :
      key => spoke.id
    }
  )

  dns_links = {
    for pair in setproduct(
      var.private_dns_zones,
      keys(local.dns_vnet_ids)
    ) :

    "${pair[0]}-${pair[1]}" => {
      zone_name = pair[0]
      vnet_key  = pair[1]
    }
  }
}

resource "azurerm_private_dns_zone_virtual_network_link" "this" {
  for_each = local.dns_links

  name = "link-${each.value.vnet_key}"

  resource_group_name = azurerm_resource_group.dns.name

  private_dns_zone_name = (
    azurerm_private_dns_zone.this[each.value.zone_name].name
  )

  virtual_network_id = local.dns_vnet_ids[each.value.vnet_key]

  registration_enabled = false

  tags = local.platform_tags
}