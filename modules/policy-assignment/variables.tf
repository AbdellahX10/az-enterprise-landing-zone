variable "name" {
  description = "Unique policy assignment name."
  type        = string
}

variable "display_name" {
  description = "Human-readable policy assignment name."
  type        = string
}

variable "description" {
  description = "Description of the policy assignment."
  type        = string
  default     = ""
}

variable "management_group_id" {
  description = "Management group resource ID."
  type        = string
}

variable "policy_definition_id" {
  description = "Policy or initiative definition resource ID."
  type        = string
}

variable "parameters" {
  description = "JSON-encoded policy assignment parameters."
  type        = string
  default     = null
}

variable "enforce" {
  description = "Whether policy effects are enforced."
  type        = bool
  default     = false
}