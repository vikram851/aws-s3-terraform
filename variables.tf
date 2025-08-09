variable "aws_region" {
  type    = string
  default = "us-east-1"
  description = "AWS region to deploy into"
}

variable "bucket_name" {
  type        = string
  description = "Name of the S3 bucket to create. Use a globally unique name."
}

variable "enable_versioning" {
  type    = bool
  default = true
}

variable "lifecycle_days_transition" {
  type    = number
  default = 30
}

variable "lifecycle_days_expire" {
  type    = number
  default = 365
}
