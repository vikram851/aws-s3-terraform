# aws-s3-terraform

Terraform project to provision an AWS S3 bucket with secure defaults and an example GitHub Actions CI workflow.

## Quickstart

1. Copy `terraform.tfvars.example` to `terraform.tfvars` and update values.
2. (Optional) Configure remote state by creating a state bucket and updating `backend.tf.example`.
3. Run:

```bash
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

## CI/CD
See `.github/workflows/terraform.yml` for an example GitHub Actions workflow.

## Security
- Bucket has versioning, server-side encryption (SSE-S3), public access blocked.
- Lifecycle rule example included (transition to STANDARD_IA after 30 days, expire after 365 days).
