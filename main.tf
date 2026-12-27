# -----------------------------------------------------
# Molecule: IAM Service-Linked Roles
# Creates one default service-linked role per AWS service.
# -----------------------------------------------------
module "roles" {
  source   = "git::https://github.com/PlatformStackPulse/tf-atom-iam-service-linked-role-aws.git?ref=91b2e0e44fb9e80d98ee49b9604d4d5e87733628"
  for_each = local.enabled ? var.roles : {}

  context      = module.this.context
  attributes   = [each.key]
  service_name = each.value.service_name
}
