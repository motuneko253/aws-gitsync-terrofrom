variable "enabled" {
  description = "Enable or disable IAM roles for CloudFormation GitSync"
  type        = bool
  default     = true
}

variable "gitsync_role_name" {
  description = "Name of the GitSync service IAM role (assumed by cloudformation.sync.codeconnections.amazonaws.com)"
  type        = string
}

variable "cfn_role_name" {
  description = "Name of the CloudFormation deployment IAM role (assumed by cloudformation.amazonaws.com)"
  type        = string
}

variable "cfn_deployment_policy_arns" {
  description = "List of IAM managed policy ARNs to attach to the CloudFormation deployment role"
  type        = list(string)
  default     = []
}
