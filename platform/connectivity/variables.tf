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

variable "hub_address_space" {
  description = "Hub virtual network address space."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "hub_subnets" {
  description = "Subnets allocated to the hub network."

  type = map(object({
    address_prefixes = list(string)
  }))

  default = {
    AzureFirewallSubnet = {
      address_prefixes = ["10.0.0.0/26"]
    }

    AzureBastionSubnet = {
      address_prefixes = ["10.0.1.0/26"]
    }

    GatewaySubnet = {
      address_prefixes = ["10.0.2.0/27"]
    }

    snet-shared-services = {
      address_prefixes = ["10.0.3.0/24"]
    }
  }
}

variable "spokes" {
  description = "Map of application spoke networks."

  type = map(object({
    address_space = list(string)
    environment   = string

    subnets = map(object({
      address_prefixes = list(string)

      private_endpoint_network_policies = optional(
        string, "Disabled"
      )
    }))
  }))
}

variable "private_dns_zones" {
  description = "Private DNS zones hosted centrally."
  type        = set(string)

  default = [
    "privatelink.blob.core.windows.net",
    "privatelink.vaultcore.azure.net",
    "privatelink.database.windows.net"
  ]
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}