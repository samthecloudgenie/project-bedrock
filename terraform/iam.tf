resource "aws_iam_user" "dev_ro_user" {
  name = "innovatemart-dev-readonly"
  tags = { Project = var.project, Environment = var.environment }
}

# Policy allowing read-only EKS/Kubernetes resource access via AWS CLI + CloudWatch read
data "aws_iam_policy_document" "dev_readonly" {
  statement {
    sid = "EksReadOnly"
    actions = [
      "eks:DescribeCluster",
      "eks:ListClusters",
      "eks:DescribeNodegroup",
      "eks:ListNodegroups",
      "eks:ListUpdates",
      "eks:DescribeUpdate"
    ]
    resources = ["*"]
  }
  statement {
    sid = "EC2Describe"
    actions = [
      "ec2:DescribeInstances",
      "ec2:DescribeNetworkInterfaces",
      "ec2:DescribeSecurityGroups",
      "ec2:DescribeSubnets"
    ]
    resources = ["*"]
  }
  statement {
    sid = "CloudWatchRead"
    actions = [
      "logs:DescribeLogGroups",
      "logs:DescribeLogStreams",
      "logs:GetLogEvents",
      "logs:FilterLogEvents"
    ]
    resources = ["*"]
  }
}

resource "aws_iam_policy" "dev_readonly_policy" {
  name   = "innovatemart-dev-readonly-policy"
  policy = data.aws_iam_policy_document.dev_readonly.json
}

resource "aws_iam_user_policy_attachment" "attach_dev_policy" {
  user       = aws_iam_user.dev_ro_user.name
  policy_arn = aws_iam_policy.dev_readonly_policy.arn
}

resource "aws_iam_access_key" "dev_ro_key" {
  user = aws_iam_user.dev_ro_user.name
  # secure: store the secret access key output securely (see outputs)
}
