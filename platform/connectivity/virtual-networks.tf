module "hub" {
  source = "../../modules/virtual-network"

  name                = "vnet-${var.project_name}-hub-${var.location}"
  resource_group_name = azurerm_resource_group.hub.name
  location            = var.location
  address_space       = var.hub_address_space
  subnets             = var.hub_subnets
  tags                = local.platform_tags
}

module "spokes" {
  source   = "../../modules/virtual-network"
  for_each = var.spokes

  name = "vnet-${var.project_name}-${each.key}-${var.location}"

  resource_group_name = azurerm_resource_group.spokes[each.key].name
  location            = var.location
  address_space       = each.value.address_space
  subnets             = each.value.subnets

  tags = merge(local.common_tags, {
    Environment = each.value.environment
  })
}