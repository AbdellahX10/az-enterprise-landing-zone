variable "name" {
  description = "Name of the Log Analytics workspace."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the workspace."
  type        = string
}

variable "location" {
  description = "Azure deployment region."
  type        = string
}

variable "sku" {
  description = "Log Analytics pricing tier."
  type        = string
  default     = "PerGB2018"
}

variable "retention_in_days" {
  description = "Workspace log retention period."
  type        = number
  default     = 30

  validation {
    condition = (
      var.retention_in_days >= 30 &&
      var.retention_in_days <= 730
    )

    error_message = "Retention must be between 30 and 730 days."
  }
}

variable "daily_quota_gb" {
  description = "Daily ingestion cap in gigabytes."
  type        = number
  default     = 0.1

  validation {
    condition = (
      var.daily_quota_gb == -1 ||
      var.daily_quota_gb > 0
    )

    error_message = "Daily quota must be positive or -1 for unlimited."
  }
}

variable "tags" {
  description = "Resource tags."
  type        = map(string)
  default     = {}
}