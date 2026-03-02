variable "assume_role_arn" {
  description = "ARN of IAM role to assume (for local development with aws login)"
  type        = string
  default     = ""
}

variable "gitsync_enabled" {
  description = "Enable/disable GitSync resources (true: deploy, false: destroy)"
  type        = bool
  default     = true
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-northeast-1"
}

variable "host_name" {
  description = "CodeStar Host name"
  type        = string
  default     = "GitLabSelfManagedHost"
}

variable "provider_endpoint" {
  description = "Self-managed GitLab endpoint URL"
  type        = string
  default     = "https://your-gitlab.example.com/"
}

variable "host_provider_type" {
  description = "Provider type for CodeStar host"
  type        = string
  default     = "GitLabSelfManaged"
}

variable "connection_name" {
  description = "CodeStar Connection name"
  type        = string
  default     = "GitLab-GitSync-Connection"
}

variable "enable_vpc_config" {
  description = "Enable VPC configuration for CodeStar Host (required when GitLab is on a private network via VPN)"
  type        = bool
  default     = false
}

variable "vpc_name" {
  description = "Name tag of the VPC to use for CodeStar Host VPC configuration"
  type        = string
  default     = ""
}

variable "subnet_name_prefix" {
  description = "Name tag prefix of the private subnets (e.g. 'your-vpn-private')"
  type        = string
  default     = ""
}

variable "home_cidr_blocks" {
  description = "CIDR blocks of home network where GitLab resides"
  type        = list(string)
  default     = []
}

# ---------------------------------------------------------------------------
# IAM roles for CloudFormation GitSync
# ---------------------------------------------------------------------------
variable "iam_gitsync_enabled" {
  description = "Enable/disable IAM roles for CloudFormation GitSync"
  type        = bool
  default     = true
}

variable "gitsync_role_name" {
  description = "Name of the GitSync service IAM role"
  type        = string
  default     = "CloudFormationGitSyncRole"
}

variable "cfn_role_name" {
  description = "Name of the CloudFormation deployment IAM role"
  type        = string
  default     = "CloudFormationDeploymentRole"
}

variable "cfn_deployment_policy_arns" {
  description = "List of IAM managed policy ARNs to attach to the CloudFormation deployment role"
  type        = list(string)
  default     = []
}
