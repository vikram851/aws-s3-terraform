data "aws_iam_policy_document" "s3_access" {
  statement {
    actions = [
      "s3:ListBucket"
    ]

    resources = [
      aws_s3_bucket.this.arn
    ]
  }

  statement {
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject"
    ]

    resources = [
      "${aws_s3_bucket.this.arn}/*"
    ]
  }
}

resource "aws_iam_policy" "s3_bucket_policy" {
  name   = "s3-access-${replace(var.bucket_name, "-", "-")}" 
  policy = data.aws_iam_policy_document.s3_access.json
}

resource "aws_iam_user" "ci_user" {
  name = "ci-s3-user-${substr(var.bucket_name, 0, 10)}"
}

resource "aws_iam_user_policy_attachment" "attach" {
  user       = aws_iam_user.ci_user.name
  policy_arn = aws_iam_policy.s3_bucket_policy.arn
}

resource "aws_iam_access_key" "ci_user_key" {
  user = aws_iam_user.ci_user.name
}
