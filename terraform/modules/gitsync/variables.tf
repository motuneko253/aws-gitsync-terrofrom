variable "enabled" {
  description = "Enable or disable GitSync resources"
  type        = bool
  default     = true
}

variable "host_name" {
  description = "CodeStar host name for self-managed GitLab"
  type        = string
}

variable "provider_endpoint" {
  description = "Base URL of self-managed GitLab (must include https://)"
  type        = string

  validation {
    condition     = can(regex("^https://", var.provider_endpoint))
    error_message = "provider_endpoint must start with https://"
  }
}

variable "host_provider_type" {
  description = "Provider type for CodeStar host"
  type        = string
  default     = "GitLabSelfManaged"

  validation {
    condition     = contains(["GitHubEnterpriseServer", "Bitbucket", "GitLabSelfManaged"], var.host_provider_type)
    error_message = "host_provider_type must be one of GitHubEnterpriseServer, Bitbucket, or GitLabSelfManaged."
  }
}

variable "connection_name" {
  description = "CodeStar connection name used by GitSync"
  type        = string
}

variable "enable_vpc_config" {
  description = "Enable VPC configuration for CodeStar Host (required when GitLab is on a private network via VPN)"
  type        = bool
  default     = false
}

variable "vpc_id" {
  description = "VPC ID for CodeStar Host VPC configuration (required to reach private GitLab via VPN)"
  type        = string
  default     = ""
}

variable "subnet_ids" {
  description = "Private subnet IDs with route to GitLab via VPN gateway"
  type        = list(string)
  default     = []
}

variable "home_cidr_blocks" {
  description = "CIDR blocks of on-premises network where GitLab resides"
  type        = list(string)
  default     = []
}
