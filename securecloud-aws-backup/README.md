# SecureCloud – Secure S3 Storage, Automated Backup & Security Monitoring

A hands-on AWS security project demonstrating secure object storage, identity and access management, audit logging, security monitoring, automated backups, recovery testing, and Infrastructure as Code using Terraform.

> **Project status:** Core AWS implementation, deletion-alert testing, backup/recovery testing, and Terraform S3 adoption are complete. Terraform source and project documentation are published. Final evidence-image publication and a last security/cost review remain.

## Objectives

- Store backup files in a private Amazon S3 bucket.
- Apply least-privilege access through an IAM user and an assumable IAM role.
- Enable versioning and server-side encryption.
- Block public access and enforce bucket-owner object ownership.
- Record management and S3 object-level activity with AWS CloudTrail.
- Send CloudTrail events to CloudWatch Logs.
- Detect S3 object deletion through a CloudWatch metric filter and alarm.
- Deliver security notifications through Amazon SNS.
- Configure automated backup and test recovery.
- Adopt existing S3 configuration into Terraform without recreating the bucket.
- Document implementation, testing and architecture in GitHub.

## Environment

| Item | Value |
|---|---|
| Cloud provider | Amazon Web Services |
| Region | Asia Pacific (Hyderabad), ap-south-2 |
| Storage | Amazon S3 |
| Backup | AWS Backup |
| Identity | AWS IAM |
| Audit | AWS CloudTrail |
| Monitoring | Amazon CloudWatch |
| Notifications | Amazon SNS |
| Infrastructure as Code | Terraform |
| Local shell | Windows PowerShell |

The live bucket name, AWS account ID, ARNs, credentials and personal identifiers are intentionally excluded from this public project overview.

## Architecture

```text
Operator
   |
   v
IAM User + MFA
   |
   v
STS AssumeRole
   |
   v
SecureCloud-Backup-Role
   |
   v
Private S3 Bucket
   |-- Versioning
   |-- SSE-S3 Encryption (AES256)
   |-- Block Public Access
   |-- BucketOwnerEnforced
   |
   +----> AWS Backup
   |         |
   |         v
   |     Backup Recovery Points
   |         |
   |         v
   |     Restore Operation
   |         |
   |         v
   |     Recovery Verification
   |
   +----> AWS CloudTrail
              |
              v
          CloudWatch Logs
              |
              v
          Deletion Metric Filter
              |
              v
          CloudWatch Alarm
              |
              v
          Amazon SNS
              |
              v
          Email Notification
```

## IAM design

The project uses the IAM user `securecloud-operator` to assume the role `SecureCloud-Backup-Role`.

The user has console access, MFA and a scoped `sts:AssumeRole` permission for that role.

The role has customer-managed policies for S3 backup operations and CloudTrail-related access. The S3 policy is scoped to the project bucket and its objects.

Successful STS authentication and role assumption were demonstrated. Earlier project testing also recorded successful S3 object upload/download and a denied bucket-listing operation before inspection permissions were expanded.

## Storage security configuration

The following configuration was verified:

- S3 bucket versioning enabled.
- Default server-side encryption using SSE-S3 (AES256).
- S3 Bucket Key setting enabled in the observed bucket configuration.
- All four S3 Block Public Access settings enabled.
- Object Ownership set to `BucketOwnerEnforced`.

The project does not claim that lifecycle expiration, replication or server access logging is configured. CLI checks during implementation found no such configurations.

## Audit and monitoring

CloudTrail trail: `securecloud-backup-audit-trail`

CloudWatch log group: `/aws/cloudtrail/securecloud-backup`

S3 object-level data events were enabled and inspected.

CloudWatch metric filter:

- Name: `S3ObjectDeletionFilter`
- Match: S3 `DeleteObject` events
- Metric namespace: `SecureCloudBackup/S3Security`
- Metric name: `S3ObjectDeletions`

CloudWatch alarm:

- Name: `SecureCloudBackup-S3ObjectDeletion-Alarm`
- Statistic: Sum
- Period: 1 minute
- Threshold: At least one matching deletion event
- Alarm action: SNS topic `SecureCloudBackup-Alerts`

The SNS email subscription was confirmed.

**End-to-end deletion alert testing was successfully completed.** A controlled deletion generated the corresponding alarm transition, and an actual SNS notification was received by email on 16 December 2026.

## Automated backup and recovery

AWS Backup plan: `SecureCloud-Daily-S3-Backup`

Backup rule: `Daily-S3-Backup`

The observed backup configuration is:

| Setting | Value |
|---|---|
| Frequency | Daily |
| Scheduled time | 12:30 AM Asia/Calcutta (UTC+05:30) |
| Start window | 8 hours |
| Completion window | 7 days |
| Retention | 7 days |
| Backup vault | Default |
| Continuous backup | Disabled |
| Cold storage transition | Not enabled |
| Malware scan mode | None |

Five completed recovery points were visible in the Default backup vault. The plan history showed three completed backup jobs and one earlier failed job with an AccessDenied result; subsequent backup jobs succeeded.

A recovery test was completed on 18 December 2026:

- The restore job completed successfully in four minutes.
- Six objects were restored to `securecloud-restore-test-20261218`.
- `backup-test.txt` was downloaded.
- Its contents were checked to verify recovery.

The earlier backup-job failure is retained in the project history for transparency. It was followed by successful backup jobs and a successful restore operation.

## Terraform adoption

The existing S3 bucket was imported into Terraform rather than recreated.

The original operational Terraform state tracks five resources:

- `aws_s3_bucket.securecloud`
- `aws_s3_bucket_versioning.securecloud`
- `aws_s3_bucket_server_side_encryption_configuration.securecloud`
- `aws_s3_bucket_public_access_block.securecloud`
- `aws_s3_bucket_ownership_controls.securecloud`

The configuration was formatted, initialized and validated successfully.

The saved Terraform plan reported:

**No changes. Your infrastructure matches the configuration.**

This confirms that the five imported resources matched the Terraform configuration at the time of the plan.

### Terraform workspace arrangement

Two separate directories are maintained:

1. `SecureCloud-Terraform/s3` — original operational workspace containing the imported Terraform state.
2. `Projects-Publish/securecloud-aws-backup/terraform/s3` — reusable Terraform source published to GitHub.

The publishing copy is not a second operational state. The original state must be preserved to avoid multiple Terraform states managing the same AWS resources.

### Run locally

From the original operational Terraform working directory:

```powershell
terraform init
terraform fmt -check
terraform validate
terraform plan
```

Ensure valid AWS credentials are available before running AWS operations.

Always review Terraform plans before applying changes. Do not run `terraform apply` merely to test the configuration.

## Repository safety

Never commit:

- `.terraform/`
- `terraform.tfstate` or state backups
- `*.tfplan` plan files or plan backups
- AWS access keys, session tokens, MFA secrets or credentials
- Raw CloudTrail exports or screenshots containing unnecessary sensitive information

The local `.gitignore` excludes Terraform working data, state, plan files, variable files, crash logs and local override files.

Keep `.terraform.lock.hcl` committed for reproducible provider selection.

## Project timeline

| Date | Milestone |
|---|---|
| 8 Dec 2026 | Project created; initial IAM role and S3 bucket established |
| 9 Dec 2026 | IAM user, MFA, role trust and scoped access tested |
| 11 Dec 2026 | CloudTrail and KMS-related audit configuration established |
| 12 Dec 2026 | S3 data events, CloudWatch Logs, deletion metric filter, alarm and SNS configured |
| 16 Dec 2026 | End-to-end S3 deletion alert and email delivery verified |
| 17–18 Dec 2026 | AWS Backup jobs, recovery points and successful restore verified |
| 18–20 Dec 2026 | Existing S3 resources imported into Terraform; no-change plan verified; reusable Terraform source published |

## Remaining work

- Publish selected, redacted original screenshots as binary files under `evidence/` (the current evidence register identifies the screenshots and their publication status; it does not imply the images are already committed).
- Complete final AWS security and cost review.
- Perform final GitHub repository review.

## Evidence and verification records

- [Evidence and verification tracker](EVIDENCE.md)
- [Screenshot evidence register](evidence/README.md)
- [Terraform no-change plan verification — 20 December 2026](evidence/terraform-no-changes-plan-2026-12-20.md)
- [Architecture source](architecture.mmd)

The evidence tracker distinguishes configuration from successful tests. The evidence register records the screenshots supplied during the project, but the original binary screenshots are not yet committed to GitHub. They must be redacted before public publication to remove credentials, MFA details, personal contact information and unnecessary account identifiers.

## Evidence standard

Each capability is labelled as **configured**, **tested**, **verified** or **published** according to the evidence available.

Completed deletion-alert and recovery tests must not be repeated merely for documentation purposes.

All screenshots and logs must be sanitized before public release.
