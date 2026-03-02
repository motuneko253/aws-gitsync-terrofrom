output "host_arn" {
  description = "ARN of CodeStar host"
  value       = try(aws_codestarconnections_host.this[0].arn, null)
}

output "host_status" {
  description = "Status of CodeStar host"
  value       = try(aws_codestarconnections_host.this[0].status, null)
}

output "connection_arn" {
  description = "ARN of CodeStar connection"
  value       = try(aws_codestarconnections_connection.this[0].arn, null)
}

output "connection_status" {
  description = "Status of CodeStar connection"
  value       = try(aws_codestarconnections_connection.this[0].connection_status, null)
}
