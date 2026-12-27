# Unit tests: mocked AWS provider, plan only, no credentials.
# Run with: terraform test -test-directory=tests/unit
#
# ARNs are assigned by AWS and unknown at plan time, so tests assert the keys of
# the arns output and the service each child role is linked to.

mock_provider "aws" {}

variables {
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  roles = {
    load-balancing = { service_name = "elasticloadbalancing.amazonaws.com" }
    scaling        = { service_name = "autoscaling.amazonaws.com" }
  }
}

run "creates_one_role_per_service" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "The module should be enabled by default."
  }

  assert {
    condition     = join(",", keys(output.arns)) == "load-balancing,scaling"
    error_message = "arns should have one entry per catalog key."
  }

  assert {
    condition     = module.roles["load-balancing"].service_name == "elasticloadbalancing.amazonaws.com" && module.roles["scaling"].service_name == "autoscaling.amazonaws.com"
    error_message = "Each role should be linked to the service named under its own key."
  }
}

run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false && length(module.roles) == 0 && length(output.arns) == 0
    error_message = "No roles should be planned when disabled."
  }
}

run "empty_catalog_creates_nothing" {
  command = plan

  variables {
    roles = {}
  }

  assert {
    condition     = length(output.arns) == 0
    error_message = "An empty catalog should plan no roles."
  }
}

run "rejects_duplicate_services" {
  command = plan

  variables {
    roles = {
      first  = { service_name = "autoscaling.amazonaws.com" }
      second = { service_name = "autoscaling.amazonaws.com" }
    }
  }

  expect_failures = [var.roles]
}
