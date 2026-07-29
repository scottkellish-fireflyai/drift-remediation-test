include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "${get_repo_root()}/modules/sns-topic"
}

inputs = {
  topic_name = "firefly-drift-remediation-test"
  tags = {
    Purpose   = "drift-remediation-test"
    ManagedBy = "terragrunt"
    Owner     = "scott-kellish"
  }
}
