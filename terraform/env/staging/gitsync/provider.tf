provider "aws" {
  region = var.region

  dynamic "assume_role" {
    for_each = var.assume_role_arn != "" ? [var.assume_role_arn] : []
    content {
      role_arn = assume_role.value
    }
  }

  default_tags {
    tags = {
      Environment = "staging"
      Project     = "GitSync"
      ManagedBy   = "Terraform"
    }
  }
}
