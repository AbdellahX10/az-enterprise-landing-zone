variable "subscription_id" {
  description = "Azure subscription ID."
  type        = string
}

variable "organisation_management_group_name" {
  description = "Name of the organisation management group."
  type        = string
  default     = "alz"
}

variable "allowed_locations" {
  description = "Azure regions permitted for resource deployments."
  type        = list(string)
  default     = ["uksouth", "ukwest"]
}

variable "required_tags" {
  description = "Tags required on resource groups."
  type        = set(string)

  default = [
    "Environment",
    "Owner",
    "CostCenter"
  ]
}

variable "enforce_policies" {
  description = "Enable enforcement of the governance baseline."
  type        = bool
  default     = false
}