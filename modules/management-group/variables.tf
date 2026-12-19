variable "name" {
  description = "Unique identifier of the management group."
  type        = string
}

variable "display_name" {
  description = "Human-readable display name of the management group."
  type        = string
}

variable "parent_management_group_id" {
  description = "Resource ID of the parent management group."
  type        = string
}