output "subscription_association_ids" {
  description = "Resource IDs of the subscription associations."

  value = {
    for key, association in azurerm_management_group_subscription_association.this :
    key => association.id
  }
}