resource "aws_security_group" "codestar" {
  count       = var.enabled && var.enable_vpc_config ? 1 : 0
  name        = "${var.host_name}-codestar-sg"
  description = "Security group for CodeStar Connections Host"
  vpc_id      = var.vpc_id

  egress {
    description = "HTTPS to GitLab (home network via VPN)"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = var.home_cidr_blocks
  }

  tags = {
    Name = "${var.host_name}-codestar-sg"
  }
}

resource "aws_codestarconnections_host" "this" {
  count = var.enabled ? 1 : 0

  name              = var.host_name
  provider_endpoint = var.provider_endpoint
  provider_type     = var.host_provider_type

  dynamic "vpc_configuration" {
    for_each = var.enable_vpc_config ? [1] : []
    content {
      vpc_id             = var.vpc_id
      subnet_ids         = var.subnet_ids
      security_group_ids = [aws_security_group.codestar[0].id]
    }
  }
}

resource "aws_codestarconnections_connection" "this" {
  count = var.enabled ? 1 : 0

  name     = var.connection_name
  host_arn = aws_codestarconnections_host.this[0].arn
}
