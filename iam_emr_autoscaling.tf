resource "aws_iam_policy" "emr_autoscaling" {
  name   = "emr_autoscaling"
  policy = templatefile("${path.module}/templates/iam/policies/emr-autoscaling.json", {})
}

resource "aws_iam_role" "emr_autoscaling" {
  name               = "emr_autoscaling"
  assume_role_policy = templatefile("${path.module}/templates/iam/assume_roles/ec2.json", {})
}

resource "aws_iam_role_policy_attachment" "emr_autoscaling" {
  policy_arn = aws_iam_policy.emr_autoscaling.arn
  role       = aws_iam_role.emr_autoscaling.name
}
