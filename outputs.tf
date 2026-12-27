output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "arns" {
  description = "ARNs of the service-linked roles by catalog key. Empty when disabled."
  value       = { for key, role in module.roles : key => role.arn }
}
