variable "roles" {
  description = "Default AWS service-linked roles by catalog key, one per service."
  type        = map(object({ service_name = string }))

  validation {
    condition     = length(distinct([for role in var.roles : role.service_name])) == length(var.roles)
    error_message = "Each AWS service may own only one default service-linked role."
  }
}
