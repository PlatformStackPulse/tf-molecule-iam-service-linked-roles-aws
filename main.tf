variable "roles" {
  description = "Default AWS service-linked roles by catalog key, one per service."
  type        = map(object({ service_name = string }))
  validation {
    condition     = length(distinct([for role in var.roles : role.service_name])) == length(var.roles)
    error_message = "Each AWS service may own only one default service-linked role."
  }
}

module "roles" {
  source   = "git::https://github.com/PlatformStackPulse/tf-atom-iam-service-linked-role-aws.git?ref=7ffd07395d7384ab57844c4899477319039b8ff3"
  for_each = module.this.enabled ? var.roles : {}

  context      = module.this.context
  attributes   = [each.key]
  service_name = each.value.service_name
}

output "arns" {
  value = { for key, role in module.roles : key => role.arn }
}
