output "id" {
  description = "Resource ID of the management group."
  value       = azurerm_management_group.this.id
}

output "name" {
  description = "Unique name of the management group."
  value       = azurerm_management_group.this.name
}

output "display_name" {
  description = "Display name of the management group."
  value       = azurerm_management_group.this.display_name
}