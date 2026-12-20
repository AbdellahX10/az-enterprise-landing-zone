variable "subscription_id" {
  description = "Subscription ID used by the AzureRM provider."
  type        = string
}

variable "subscription_associations" {
  description = "Map of subscriptions and their target management groups."

  type = map(object({
    subscription_id       = string
    management_group_name = string
  }))

  default = {}
}