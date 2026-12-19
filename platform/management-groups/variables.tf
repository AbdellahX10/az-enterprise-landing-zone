variable "subscription_id" {
  description = "Azure subscription ID used by the AzureRM provider."
  type        = string
}

variable "parent_management_group_id" {
  description = "Resource ID of the existing parent management group."
  type        = string
}

variable "management_group_prefix" {
  description = "Prefix applied to management group identifiers."
  type        = string
  default     = "alz"
}

variable "organisation_name" {
  description = "Display name of the organisation."
  type        = string
  default     = "CloudComputing"
}