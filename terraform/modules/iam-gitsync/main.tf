# ---------------------------------------------------------------------------
# GitSync サービスロール
# cloudformation.sync.codeconnections.amazonaws.com が引き受けるロール。
# git リポジトリの変更を検知し、CloudFormation ChangeSet を作成・実行する。
# ---------------------------------------------------------------------------
data "aws_caller_identity" "current" {
  count = var.enabled ? 1 : 0
}

data "aws_iam_policy_document" "gitsync_trust" {
  count = var.enabled ? 1 : 0

  statement {
    sid     = "CfnGitSyncTrustPolicy"
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["cloudformation.sync.codeconnections.amazonaws.com"]
    }

    # confused deputy 対策: 自アカウントからのみ引き受け可能にする
    # ref: https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/git-sync-prereq.html
    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [data.aws_caller_identity.current[0].account_id]
    }
  }
}

resource "aws_iam_role" "gitsync" {
  count = var.enabled ? 1 : 0

  name               = var.gitsync_role_name
  description        = "CloudFormation GitSync service role"
  assume_role_policy = data.aws_iam_policy_document.gitsync_trust[0].json
}

data "aws_iam_policy_document" "gitsync_permissions" {
  count = var.enabled ? 1 : 0

  statement {
    sid    = "CloudFormationStack"
    effect = "Allow"
    actions = [
      "cloudformation:CreateChangeSet",
      "cloudformation:DeleteChangeSet",
      "cloudformation:DescribeChangeSet",
      "cloudformation:DescribeStackEvents",
      "cloudformation:DescribeStacks",
      "cloudformation:ExecuteChangeSet",
      "cloudformation:GetTemplate",
      "cloudformation:ListChangeSets",
    ]
    resources = ["arn:aws:cloudformation:*:*:stack/*"]
  }

  # ListStacks・ValidateTemplate はリソースレベル権限をサポートしないため * が必要
  statement {
    sid    = "CloudFormationGlobal"
    effect = "Allow"
    actions = [
      "cloudformation:ListStacks",       #checkov:skip=CKV_AWS_111:does not support resource-level permissions
      "cloudformation:ValidateTemplate", #checkov:skip=CKV_AWS_111:does not support resource-level permissions
    ]
    #checkov:skip=CKV_AWS_111:actions above do not support resource-level permissions
    #checkov:skip=CKV_AWS_356:actions above do not support resource-level permissions
    resources = ["*"]
  }

  # GitSync がリポジトリ変更・PR イベントを受け取るための EventBridge ルールを管理する。
  # events:ManagedBy 条件により GitSync サービス管理のルールのみに限定。
  statement {
    sid    = "EventBridgeManagedRules"
    effect = "Allow"
    actions = [
      "events:PutRule",
      "events:PutTargets",
    ]
    #checkov:skip=CKV_AWS_111:EventBridge rules do not support resource-level permissions at creation time
    #checkov:skip=CKV_AWS_356:EventBridge rules do not support resource-level permissions at creation time
    resources = ["*"]
    condition {
      test     = "StringEquals"
      variable = "events:ManagedBy"
      values   = ["cloudformation.sync.codeconnections.amazonaws.com"]
    }
  }

  # 既存ルールの確認に必要
  statement {
    sid     = "EventBridgeDescribeRule"
    effect  = "Allow"
    actions = ["events:DescribeRule"]
    #checkov:skip=CKV_AWS_111:does not support resource-level permissions
    #checkov:skip=CKV_AWS_356:does not support resource-level permissions
    resources = ["*"]
  }

}

resource "aws_iam_role_policy" "gitsync" {
  count = var.enabled ? 1 : 0

  name   = "${var.gitsync_role_name}-policy"
  role   = aws_iam_role.gitsync[0].id
  policy = data.aws_iam_policy_document.gitsync_permissions[0].json
}

# ---------------------------------------------------------------------------
# CFn デプロイロール
# cloudformation.amazonaws.com が引き受けるロール。
# 実際のリソース (S3, Lambda など) の作成・更新・削除を行う。
# 必要なポリシーは cfn_deployment_policy_arns で指定する。
# ---------------------------------------------------------------------------
data "aws_iam_policy_document" "cfn_trust" {
  count = var.enabled ? 1 : 0

  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["cloudformation.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "cfn" {
  count = var.enabled ? 1 : 0

  name               = var.cfn_role_name
  description        = "CloudFormation deployment role for GitSync"
  assume_role_policy = data.aws_iam_policy_document.cfn_trust[0].json
}

resource "aws_iam_role_policy_attachment" "cfn" {
  for_each = var.enabled ? toset(var.cfn_deployment_policy_arns) : toset([])

  role       = aws_iam_role.cfn[0].name
  policy_arn = each.value
}
