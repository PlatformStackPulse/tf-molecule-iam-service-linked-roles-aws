module "service_linked_roles" {
  source = "../../"

  namespace   = "psp"
  environment = "dev"
  name        = "shared"

  roles = {
    load-balancing = { service_name = "elasticloadbalancing.amazonaws.com" }
    scaling        = { service_name = "autoscaling.amazonaws.com" }
  }

  tags = {
    Owner = "platform-engineering"
  }
}

output "arns" {
  description = "ARNs of the service-linked roles by catalog key."
  value       = module.service_linked_roles.arns
}
