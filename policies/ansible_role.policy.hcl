# A failed Ansible run has to fail the apply, as it does in this module. In an HCP Terraform or Terraform
# Enterprise policy set this checks every ansible_playbook in a plan, whichever module or resource block
# it comes from.
policy {
  required_providers {
    ansible = {
      source  = "ansible/ansible"
      version = ">= 1.5.0, < 2.0.0"
    }
  }
}

resource_policy "ansible_playbook" "failed_run_is_an_error" {
  enforcement_level = "advisory"

  enforce {
    condition     = attrs.ignore_playbook_failure == false
    error_message = "Set ignore_playbook_failure to false, so that a failed run is an error, not a warning that hides a host left half configured. Ignore this for a playbook that is meant to fail, for example in a test."
  }
}
