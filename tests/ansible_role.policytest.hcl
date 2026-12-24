policytest {
  targets = ["ansible_role.policy.hcl"]
}

# What the module builds when only the required inputs are given. The module leaves the argument out, and
# the provider fills in false.
resource "ansible_playbook" "module_defaults" {
  attrs = {
    ignore_playbook_failure = false
  }
}

resource "ansible_playbook" "failure_ignored" {
  expect_failure = true
  attrs = {
    ignore_playbook_failure = true
  }
}
