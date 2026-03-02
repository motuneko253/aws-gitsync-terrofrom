output "gitsync_role_arn" {
  description = "ARN of the GitSync service role"
  value       = try(aws_iam_role.gitsync[0].arn, null)
}

output "gitsync_role_name" {
  description = "Name of the GitSync service role"
  value       = try(aws_iam_role.gitsync[0].name, null)
}

output "cfn_role_arn" {
  description = "ARN of the CloudFormation deployment role"
  value       = try(aws_iam_role.cfn[0].arn, null)
}

output "cfn_role_name" {
  description = "Name of the CloudFormation deployment role"
  value       = try(aws_iam_role.cfn[0].name, null)
}
