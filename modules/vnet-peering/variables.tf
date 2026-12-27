variable "name" {
  description = "Name of the virtual network peering."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group of the local virtual network."
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the local virtual network."
  type        = string
}

variable "remote_virtual_network_id" {
  description = "Resource ID of the remote virtual network."
  type        = string
}

variable "allow_forwarded_traffic" {
  description = "Allow traffic forwarded by the remote network."
  type        = bool
  default     = false
}

variable "allow_gateway_transit" {
  description = "Allow the remote network to use the local gateway."
  type        = bool
  default     = false
}

variable "use_remote_gateways" {
  description = "Use a gateway in the remote virtual network."
  type        = bool
  default     = false
}