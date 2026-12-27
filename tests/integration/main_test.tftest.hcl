# No integration tests, by design.
#
# AWS allows one default service-linked role per service per account, and many
# accounts already have them because services create them on first use. Applying
# this module in a shared account can therefore fail on an existing role, or
# delete one that is in use on cleanup. Behaviour is covered by the mocked plan
# tests in tests/unit.
