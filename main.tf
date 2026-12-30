resource "aws_sns_topic" "demo-topic" {
  name           = "demo-topic"
  policy         = jsonencode({
  "Id": "__default_policy_ID",
  "Statement": [
    {
      "Action": [
        "SNS:Publish",
        "SNS:RemovePermission",
        "SNS:SetTopicAttributes",
        "SNS:DeleteTopic",
        "SNS:ListSubscriptionsByTopic",
        "SNS:GetTopicAttributes",
        "SNS:AddPermission",
        "SNS:Subscribe"
      ],
      "Condition": {
        "StringEquals": {
          "AWS:SourceOwner": "714715198808"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "AWS": "*"
      },
      "Resource": "arn:aws:sns:us-east-1:714715198808:demo-topic",
      "Sid": "__default_statement_ID"
    }
  ],
  "Version": "2008-10-17"
})
  region         = "us-east-1"
  tracing_config = "PassThrough"
}

