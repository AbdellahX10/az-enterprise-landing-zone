# Enterprise intermediate root management group

module "organisation" {
  source = "../../modules/management-group"

  name                       = var.management_group_prefix
  display_name               = var.organisation_name
  parent_management_group_id = var.parent_management_group_id
}

# First-level management groups

module "root_groups" {
  source   = "../../modules/management-group"
  for_each = local.root_management_groups

  name                       = "${var.management_group_prefix}-${each.key}"
  display_name               = each.value
  parent_management_group_id = module.organisation.id
}

# Platform management groups

module "platform_groups" {
  source   = "../../modules/management-group"
  for_each = local.platform_management_groups

  name                       = "${var.management_group_prefix}-${each.key}"
  display_name               = each.value
  parent_management_group_id = module.root_groups["platform"].id
}

# Application landing zone management groups

module "workload_groups" {
  source   = "../../modules/management-group"
  for_each = local.workload_management_groups

  name                       = "${var.management_group_prefix}-${each.key}"
  display_name               = each.value
  parent_management_group_id = module.root_groups["landing-zones"].id
}