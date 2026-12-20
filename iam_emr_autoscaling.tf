resource "aws_iam_policy" "emr_autoscaling" {
  name   = "emr_autoscaling"
  policy = templatefile("${path.module}/templates/iam/policies/emr-autoscaling.json", {})
}

data "aws_iam_policy_document" "emr_autoscaling_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["application-autoscaling.amazonaws.com", "elasticmapreduce.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "emr_autoscaling" {
  name               = "emr_autoscaling"
  assume_role_policy = data.aws_iam_policy_document.emr_autoscaling_assume_role.json
}

resource "aws_iam_role_policy_attachment" "emr_autoscaling" {
  policy_arn = aws_iam_policy.emr_autoscaling.arn
  role       = aws_iam_role.emr_autoscaling.name
}
