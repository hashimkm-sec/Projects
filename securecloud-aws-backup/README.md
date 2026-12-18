# SecureCloud – Secure S3 Storage, Backup & Security Monitoring

A hands-on AWS security project documenting the configuration and verification of a private S3 storage environment, identity controls, audit logging, deletion monitoring, and Terraform adoption.

> **Project status:** In progress. This repository documents verified configuration and test results separately from planned or not-yet-demonstrated capabilities. It is not presented as a fully automated backup platform yet.

## Objectives

- Store backup files in a private Amazon S3 bucket.
- Apply least-privilege access through an IAM user and an assumable IAM role.
- Enable versioning and server-side encryption.
- Block public access and enforce bucket-owner object ownership.
- Record management and S3 object-level activity with AWS CloudTrail.
- Send CloudTrail events to CloudWatch Logs.
- Detect S3 object deletion through a CloudWatch metric filter and alarm.
- Notify an email endpoint through Amazon SNS.
- Adopt existing S3 configuration into Terraform without recreating the bucket.

## Environment

| Item | Value |
|---|---|
| Cloud provider | Amazon Web Services |
| Region | Asia Pacific (Hyderabad), ap-south-2 |
| Storage | Amazon S3 |
| Identity | AWS IAM |
| Audit | AWS CloudTrail |
| Monitoring | Amazon CloudWatch |
| Notifications | Amazon SNS |
| Infrastructure as Code | Terraform |
| Local shell | Windows PowerShell |

The bucket name and account-specific identifiers are intentionally not repeated in this public project overview. They are defined in the local Terraform configuration and AWS account.

## Architecture

```text
Operator
  |
  | IAM user + MFA
  v
STS AssumeRole
  |
  v
SecureCloud-Backup-Role
  |
  | scoped S3 permissions
  v
Private S3 bucket
  |-- Versioning
  |-- Server-side encryption (SSE-S3 / AES256)
  |-- Block Public Access
  |-- Bucket-owner-enforced ownership
  |
  +--> CloudTrail management events
  +--> CloudTrail S3 data events
          |
          v
      CloudWatch Logs
          |
          v
      Metric filter: S3ObjectDeletionFilter
          |
          v
      Metric: SecureCloudBackup/S3Security
          |
          v
      Alarm: SecureCloudBackup-S3ObjectDeletion-Alarm
          |
          v
      SNS topic: SecureCloudBackup-Alerts
          |
          v
      Confirmed email subscription
```

## IAM design

The project uses the IAM user `securecloud-operator` to assume the role `SecureCloud-Backup-Role`. The user has MFA enabled and a narrowly scoped `sts:AssumeRole` permission for that role.

The role has customer-managed policies for S3 backup operations and CloudTrail-related access. The S3 policy is scoped to the project bucket and its objects. It grants bucket listing/inspection and object upload/download/version-read actions. Object deletion is deliberately not included in the shown object-operation statement.

A successful STS caller-identity check confirmed that the CLI session was operating as the assumed role. Earlier project testing also recorded successful S3 object upload/download and a denied bucket-listing operation before the inspection permissions were expanded.

## Storage security configuration

Verified configuration includes:

- S3 bucket versioning enabled.
- Default server-side encryption using SSE-S3 (AES256) and S3 Bucket Keys.
- All four S3 Block Public Access settings enabled.
- Object Ownership set to `BucketOwnerEnforced`.
- Bucket policy and ACL inspection permissions added to the role after Terraform import initially encountered access-denied errors.

The project does not claim that lifecycle expiration, replication, or server access logging is configured. CLI checks during the build found no lifecycle configuration, replication configuration, or bucket-tag set; the logging check returned no logging configuration.

## Audit and monitoring

CloudTrail trail: `securecloud-backup-audit-trail`

CloudWatch log group: `/aws/cloudtrail/securecloud-backup`

CloudWatch metric filter:
- Name: `S3ObjectDeletionFilter`
- Match: S3 `DeleteObject` events
- Metric namespace: `SecureCloudBackup/S3Security`
- Metric name: `S3ObjectDeletions`

CloudWatch alarm:
- Name: `SecureCloudBackup-S3ObjectDeletion-Alarm`
- Statistic: Sum
- Period: 1 minute
- Threshold: at least 1 matching deletion event
- Alarm action: SNS topic `SecureCloudBackup-Alerts`

The SNS email subscription was confirmed. End-to-end proof of a deletion causing an alarm transition and an email delivery remains a test to complete; configuration alone is not treated as proof of delivery.

## Terraform adoption

The existing S3 bucket was imported into Terraform rather than recreated. The local Terraform state currently tracks these resources:

- `aws_s3_bucket.securecloud`
- `aws_s3_bucket_versioning.securecloud`
- `aws_s3_bucket_server_side_encryption_configuration.securecloud`
- `aws_s3_bucket_public_access_block.securecloud`
- `aws_s3_bucket_ownership_controls.securecloud`

The configuration was formatted and validated successfully. A saved plan completed with **no changes**, indicating that the imported resources matched the current Terraform configuration at the time of the check.

The AWS provider configuration uses the `ap-south-2` region. The CLI obtains temporary credentials through the configured AWS CLI profile with MFA; temporary session credentials must be refreshed when expired.

### Run locally

From the Terraform working directory:

```powershell
terraform init
terraform fmt
terraform validate

# Refresh temporary MFA-backed role credentials before Terraform operations.
terraform plan
```

Review every plan before applying it. Do not run `terraform apply` merely to test the configuration; the imported resources already exist and the current plan reported no changes.

## Repository safety

Never commit:
- `.terraform/`
- `terraform.tfstate` or state backups
- `*.tfplan` plan files or plan backups
- AWS access keys, session tokens, MFA secrets, or credentials
- Raw CloudTrail exports or screenshots containing account IDs, source IPs, request IDs, or other sensitive identifiers

The local `.gitignore` excludes Terraform working data, state, plan files, variable files, crash logs, and local override files. Keep the provider lock file `.terraform.lock.hcl` committed for reproducible provider selection.

## Remaining work

- Complete and document the controlled S3 deletion-alert test.
- Verify CloudTrail event arrival, metric increment, alarm transition, and actual SNS email delivery.
- Implement and test the automated backup workflow.
- Complete a documented version-recovery drill.
- Review the final Terraform configuration and state handling.
- Perform a cost and security review.
- Add sanitized evidence and a final architecture diagram.

## Evidence standard

Each capability should be labelled as **configured**, **tested**, or **verified** based on actual AWS output. Screenshots and logs added later must be sanitized before publication.
