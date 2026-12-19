output "organisation_management_group_id" {
  description = "Resource ID of the organisation management group."
  value       = module.organisation.id
}

output "root_management_group_ids" {
  description = "Resource IDs of the first-level management groups."

  value = {
    for key, group in module.root_groups :
    key => group.id
  }
}

output "platform_management_group_ids" {
  description = "Resource IDs of the platform management groups."

  value = {
    for key, group in module.platform_groups :
    key => group.id
  }
}

output "workload_management_group_ids" {
  description = "Resource IDs of the workload management groups."

  value = {
    for key, group in module.workload_groups :
    key => group.id
  }
}