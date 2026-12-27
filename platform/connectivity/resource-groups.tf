resource "azurerm_resource_group" "hub" {
  name     = local.hub_resource_group_name
  location = var.location
  tags     = local.platform_tags
}

resource "azurerm_resource_group" "dns" {
  name     = local.dns_resource_group_name
  location = var.location
  tags     = local.platform_tags
}

resource "azurerm_resource_group" "spokes" {
  for_each = var.spokes

  name = "rg-${var.project_name}-network-${each.key}-${var.location}"

  location = var.location

  tags = merge(local.common_tags, {
    Environment = each.value.environment
  })
}