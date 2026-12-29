variable "subscription_id" {
  description = "Azure subscription ID."
  type        = string
}

variable "location" {
  description = "Primary Azure deployment region."
  type        = string
  default     = "uksouth"
}

variable "project_name" {
  description = "Project naming prefix."
  type        = string
  default     = "alz"
}

variable "retention_in_days" {
  description = "Log Analytics retention period."
  type        = number
  default     = 30
}

variable "daily_quota_gb" {
  description = "Daily Log Analytics ingestion cap."
  type        = number
  default     = 0.1
}

variable "alert_email_address" {
  description = "Email address for platform operations alerts."
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}