output "host_arn" {
  description = "ARN of CodeStar host"
  value       = module.gitsync.host_arn
}

output "host_status" {
  description = "Status of CodeStar host"
  value       = module.gitsync.host_status
}

output "connection_arn" {
  description = "ARN of CodeStar connection"
  value       = module.gitsync.connection_arn
}

output "connection_status" {
  description = "Status of CodeStar connection"
  value       = module.gitsync.connection_status
}

output "gitsync_role_arn" {
  description = "ARN of the GitSync service role"
  value       = module.iam_gitsync.gitsync_role_arn
}

output "cfn_role_arn" {
  description = "ARN of the CloudFormation deployment role"
  value       = module.iam_gitsync.cfn_role_arn
}
