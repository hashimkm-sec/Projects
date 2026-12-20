# SecureCloud evidence library

This directory contains the selected screenshot evidence for the AWS project. The files are grouped by implementation area and linked below for quick review.

## 1. S3 security

| Screenshot | What it demonstrates |
|---|---|
| [S3 versioning](screenshots/s3-versioning-properties.webp) | Versioning enabled on the project bucket |
| [S3 encryption](screenshots/s3-encryption-properties.webp) | Default SSE-S3 encryption and Bucket Key setting |
| [Backup recovery points](screenshots/s3-backup-recovery-points.webp) | Completed recovery points in the AWS Backup vault |

## 2. IAM access control

| Screenshot | What it demonstrates |
|---|---|
| [IAM user and access setup](screenshots/iam-user-and-access-setup.png) | IAM user/access configuration |
| [IAM policy configuration](screenshots/iam-policy-configuration.png) | Policy configuration evidence |
| [IAM role policy review](screenshots/iam-role-policy-review.png) | Role and policy review |

## 3. Audit, monitoring and notification

| Screenshot | What it demonstrates |
|---|---|
| [SNS subscription](screenshots/sns-subscription-evidence.png) | SNS email subscription confirmation |
| [CloudWatch alarm state](screenshots/cloudwatch-alarm-state.webp) | Alarm state evidence |
| [Deletion alert email](screenshots/deletion-alert-email.webp) | Actual email notification from the deletion alert test |

## 4. Backup and recovery

| Screenshot | What it demonstrates |
|---|---|
| [Backup job evidence](screenshots/backup-job-evidence.webp) | Backup job history |
| [Restore job completed](screenshots/restore-job-completed.webp) | Successful restore job |
| [Backup restore verification](screenshots/backup-restore-verification.webp) | Restore workflow and recovered data verification |

## 5. Terraform

| Screenshot | What it demonstrates |
|---|---|
| [Terraform no-change plan](screenshots/terraform-no-change-plan.png) | Plan refreshed five imported resources and reported no changes |
| [Terraform state and validation](screenshots/terraform-state-and-validation.webp) | Terraform state and validation evidence |

## Evidence interpretation

- The deletion alert email records a successful end-to-end test completed on 16 December 2026.
- The restore screenshots support the successful restore completed on 18 December 2026, including six recovered objects and the subsequent file-content check.
- The Terraform plan screenshot supports the no-change plan completed on 20 December 2026.
- The screenshot inventory contains 15 image files. It is a selected evidence set, not a claim that every intermediate console screen is included.

## Privacy review before public sharing

These screenshots were supplied for the project and committed as image files. A final visual privacy review is still required before broad public sharing. Inspect the full-resolution images and redact account IDs, personal email addresses, account display names, source IPs and unnecessary resource identifiers. Never publish AWS credentials, secret keys, session tokens or MFA secrets.

The evidence is intended to prove service settings and outcomes. Keep the relevant setting, status, date and test result visible when redacting.

## Related project records

- [Project overview](../README.md)
- [Evidence and verification tracker](../EVIDENCE.md)
- [Terraform no-change plan verification](terraform-no-changes-plan-2026-12-20.md)
- [Architecture source](../architecture.mmd)
