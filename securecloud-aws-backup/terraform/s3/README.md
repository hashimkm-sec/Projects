# SecureCloud S3 Terraform configuration

This directory contains the reusable Terraform source for the SecureCloud S3 bucket and its four security/configuration resources.

## Managed resources

| Terraform address | Purpose |
|---|---|
| `aws_s3_bucket.securecloud` | Existing S3 bucket |
| `aws_s3_bucket_versioning.securecloud` | Versioning enabled |
| `aws_s3_bucket_server_side_encryption_configuration.securecloud` | SSE-S3 (AES256) and Bucket Key |
| `aws_s3_bucket_public_access_block.securecloud` | All four public-access block settings enabled |
| `aws_s3_bucket_ownership_controls.securecloud` | BucketOwnerEnforced ownership |

The AWS provider region is set to `ap-south-2`. The bucket name is supplied as an input variable and is not committed.

## Files

- `main.tf` — provider, input variable and resource definitions.
- `terraform.tfvars.example` — example input format; replace the placeholder only in a local, untracked `.tfvars` file.
- `.terraform.lock.hcl` — provider dependency lock file.
- `.gitignore` — excludes local state, plans, credentials and environment-specific variable files.

## Important state-safety warning

The live AWS resources were imported into a separate, original operational Terraform workspace on the project machine. That workspace's state is authoritative.

**This published directory is a source-code copy only. It does not contain the operational state.** Do not initialize this folder and run a plan or apply against the live bucket as though it were already managing the imported resources. Without the matching state, Terraform may propose creating resources that already exist.

Do not upload `.tfstate`, `.tfstate.backup`, credentials, local variable files or saved plan files to GitHub.

## Validation record

The published source copy was formatted, initialized with the AWS provider and validated during the project work. Separately, the original operational workspace refreshed the five imported resources and returned:

```text
No changes. Your infrastructure matches the configuration.
```

See the [Terraform plan verification record](../../evidence/terraform-no-changes-plan-2026-12-20.md) and [project evidence tracker](../../EVIDENCE.md).

## Safe review commands

From a clean copy, formatting can be checked without touching AWS:

```powershell
terraform fmt -check
```

Do not run `terraform apply` from this source-only directory. Any future operational use must first deliberately configure and verify the correct state, AWS identity, region and bucket ownership.
