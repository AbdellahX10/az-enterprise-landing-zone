output "id" {
  description = "Virtual network resource ID."
  value       = azurerm_virtual_network.this.id
}

output "name" {
  description = "Virtual network name."
  value       = azurerm_virtual_network.this.name
}

output "resource_group_name" {
  description = "Virtual network resource group."
  value       = azurerm_virtual_network.this.resource_group_name
}

output "address_space" {
  description = "Virtual network address space."
  value       = azurerm_virtual_network.this.address_space
}

output "subnet_ids" {
  description = "Map of subnet names and resource IDs."

  value = {
    for name, subnet in azurerm_subnet.this :
    name => subnet.id
  }
}