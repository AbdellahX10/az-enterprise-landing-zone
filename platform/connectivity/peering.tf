module "hub_to_spoke" {
  source   = "../../modules/vnet-peering"
  for_each = var.spokes

  name = "peer-hub-to-${each.key}"

  resource_group_name       = module.hub.resource_group_name
  virtual_network_name      = module.hub.name
  remote_virtual_network_id = module.spokes[each.key].id

  allow_forwarded_traffic = false
  allow_gateway_transit   = false
  use_remote_gateways     = false
}

module "spoke_to_hub" {
  source   = "../../modules/vnet-peering"
  for_each = var.spokes

  name = "peer-${each.key}-to-hub"

  resource_group_name       = module.spokes[each.key].resource_group_name
  virtual_network_name      = module.spokes[each.key].name
  remote_virtual_network_id = module.hub.id

  allow_forwarded_traffic = false
  allow_gateway_transit   = false
  use_remote_gateways     = false

  depends_on = [module.hub_to_spoke]
}