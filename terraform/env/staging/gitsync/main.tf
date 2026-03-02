data "aws_vpc" "vpn" {
  count = var.enable_vpc_config ? 1 : 0

  filter {
    name   = "tag:Name"
    values = [var.vpc_name]
  }
}

data "aws_subnets" "private" {
  count = var.enable_vpc_config ? 1 : 0

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.vpn[0].id]
  }
  filter {
    name   = "tag:Name"
    values = ["${var.subnet_name_prefix}-*"]
  }
}

module "gitsync" {
  source = "../../../modules/gitsync"

  enabled            = var.gitsync_enabled
  host_name          = var.host_name
  provider_endpoint  = var.provider_endpoint
  host_provider_type = var.host_provider_type
  connection_name    = var.connection_name

  enable_vpc_config = var.enable_vpc_config
  vpc_id            = var.enable_vpc_config ? data.aws_vpc.vpn[0].id : ""
  subnet_ids        = var.enable_vpc_config ? data.aws_subnets.private[0].ids : []
  home_cidr_blocks  = var.enable_vpc_config ? var.home_cidr_blocks : []
}

module "iam_gitsync" {
  source = "../../../modules/iam-gitsync"

  enabled                    = var.iam_gitsync_enabled
  gitsync_role_name          = var.gitsync_role_name
  cfn_role_name              = var.cfn_role_name
  cfn_deployment_policy_arns = var.cfn_deployment_policy_arns
}
