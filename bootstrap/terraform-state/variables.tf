variable "subscription_id" {
  description = "Azure subscription ID used for the landing zone bootstrap resources."
  type        = string
}

variable "location" {
  description = "Azure region used for the Terraform backend resources."
  type        = string
  default     = "uksouth"
}

variable "environment" {
  description = "Environment designation for the bootstrap resources."
  type        = string
  default     = "platform"
}

variable "project_name" {
  description = "Short name identifying the Azure Landing Zone project."
  type        = string
  default     = "alz"
}