output "hub_virtual_network_id" {
  description = "Resource ID of the hub virtual network."
  value       = module.hub.id
}

output "hub_virtual_network_name" {
  description = "Name of the hub virtual network."
  value       = module.hub.name
}

output "hub_subnet_ids" {
  description = "Map of hub subnet resource IDs."
  value       = module.hub.subnet_ids
}

output "spoke_virtual_network_ids" {
  description = "Map of spoke virtual network IDs."

  value = {
    for key, spoke in module.spokes :
    key => spoke.id
  }
}

output "spoke_subnet_ids" {
  description = "Map of spoke subnet IDs."

  value = {
    for key, spoke in module.spokes :
    key => spoke.subnet_ids
  }
}

output "private_dns_zone_ids" {
  description = "Map of private DNS zone resource IDs."

  value = {
    for key, zone in azurerm_private_dns_zone.this :
    key => zone.id
  }
}

output "hub_resource_group_name" {
  description = "Hub connectivity resource group."
  value       = azurerm_resource_group.hub.name
}

output "dns_resource_group_name" {
  description = "Centralised DNS resource group."
  value       = azurerm_resource_group.dns.name
}

output "spoke_resource_group_names" {
  description = "Map of spoke networking resource groups."

  value = {
    for key, rg in azurerm_resource_group.spokes :
    key => rg.name
  }
}