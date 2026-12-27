variable "name" {
  description = "Name of the virtual network."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the virtual network."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "address_space" {
  description = "Address spaces allocated to the virtual network."
  type        = list(string)
}

variable "subnets" {
  description = "Map of subnet configurations."

  type = map(object({
    address_prefixes = list(string)

    private_endpoint_network_policies = optional(
      string, "Disabled"
    )
  }))

  default = {}
}

variable "tags" {
  description = "Tags applied to the virtual network."
  type        = map(string)
  default     = {}
}