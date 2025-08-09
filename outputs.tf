output "bucket_name" {
  description = "The name of the created S3 bucket"
  value       = aws_s3_bucket.this.bucket
}

output "bucket_arn" {
  description = "The ARN of the created S3 bucket"
  value       = aws_s3_bucket.this.arn
}

output "ci_access_key_id" {
  description = "Access key ID for the CI user (if created)"
  value       = aws_iam_access_key.ci_user_key.id
  sensitive   = false
  depends_on  = [aws_iam_access_key.ci_user_key]
}

output "ci_secret_access_key" {
  description = "Secret access key for the CI user (if created)"
  value       = aws_iam_access_key.ci_user_key.secret
  sensitive   = true
  depends_on  = [aws_iam_access_key.ci_user_key]
}
