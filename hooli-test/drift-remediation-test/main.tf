resource "aws_sns_topic" "drift_test" {
  name = "firefly-drift-remediation-test"

  tags = {
    Purpose   = "drift-remediation-test"
    ManagedBy = "terragrunt"
    Owner     = "scott-kellish"
  }
}

output "sns_topic_arn" {
  value = aws_sns_topic.drift_test.arn
}

