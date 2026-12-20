# SecureCloud — Secure S3 Storage, Automated Backup & Security Monitoring

A hands-on AWS security engineering project covering secure object storage, IAM access control, CloudTrail auditing, CloudWatch detection, SNS notifications, automated backups, recovery testing and Terraform adoption.

**Project status:** Core AWS implementation and key validation tests are complete. Terraform source and project documentation are published. The screenshot collection has been audited and unrelated or incorrectly labelled images removed. The remaining screenshots are a selected subset; some configuration claims are supported by the project test record rather than a retained screenshot.

## Project highlights

- Secured an Amazon S3 bucket with versioning, SSE-S3 encryption, Block Public Access and BucketOwnerEnforced ownership.
- Implemented an IAM user with MFA and an assumable least-privilege role.
- Enabled CloudTrail management and S3 object-level data-event auditing.
- Routed CloudTrail events to CloudWatch Logs.
- Built a CloudWatch metric filter and alarm for S3 object deletion.
- Delivered the deletion alert through SNS email.
- Configured daily AWS Backup and verified a successful restore.
- Imported five existing S3 resources into Terraform and confirmed a no-change plan.
- Published reusable Terraform source and project evidence to GitHub.

## Architecture

```text
Operator
   |
   v
IAM user + MFA
   |
   v
STS AssumeRole
   |
   v
SecureCloud backup role
   |
   v
Private S3 bucket
   |-- Versioning
   |-- SSE-S3 (AES256)
   |-- Block Public Access
   |-- BucketOwnerEnforced
   |
   +----> AWS Backup ----> Recovery points ----> Restore test
   |
   +----> CloudTrail ----> CloudWatch Logs
                              |
                              v
                      S3 DeleteObject filter
                              |
                              v
                        CloudWatch alarm
                              |
                              v
                          SNS topic
                              |
                              v
                       Email notification
```

[Architecture source (Mermaid)](architecture.mmd)

## Environment

| Component | Implementation |
|---|---|
| Cloud | AWS |
| Region | Asia Pacific (Hyderabad), ap-south-2 |
| Object storage | Amazon S3 |
| Identity | AWS IAM / STS |
| Audit | AWS CloudTrail |
| Monitoring | Amazon CloudWatch |
| Notifications | Amazon SNS |
| Backup and recovery | AWS Backup |
| Infrastructure as Code | Terraform |
| Operator environment | Windows PowerShell |

## Security configuration

| Control | Observed implementation |
|---|---|
| S3 versioning | Enabled |
| Default encryption | SSE-S3 (AES256) |
| Bucket Key setting | Enabled in the observed bucket configuration |
| Block Public Access | All four settings enabled |
| Object ownership | BucketOwnerEnforced; ACLs disabled |
| IAM | MFA-protected user and assumable role |
| Audit | CloudTrail with S3 object-level data events |
| Detection | CloudWatch metric filter and alarm for DeleteObject |
| Notification | Confirmed SNS email subscription |

The project does not claim S3 lifecycle expiration, replication, server access logging or EventBridge notifications; these were not configured in the recorded checks.

## Security monitoring: end-to-end result

CloudTrail trail: `securecloud-backup-audit-trail`  
CloudWatch log group: `/aws/cloudtrail/securecloud-backup`  
Metric filter: `S3ObjectDeletionFilter`  
Metric: `SecureCloudBackup/S3Security — S3ObjectDeletions`  
Alarm: `SecureCloudBackup-S3ObjectDeletion-Alarm`  
SNS topic: `SecureCloudBackup-Alerts`

A controlled S3 deletion generated the metric, moved the CloudWatch alarm into ALARM, and produced an actual SNS email notification. This end-to-end test was completed on 16 December 2026.

## Backup and recovery result

Backup plan: `SecureCloud-Daily-S3-Backup`  
Rule: `Daily-S3-Backup`

The observed rule is daily at 12:30 AM Asia/Calcutta (UTC+05:30), with an eight-hour start window, seven-day completion window and seven-day retention in the Default vault.

Five completed recovery points were visible in the vault. The plan history showed three completed jobs and one earlier failed job with an AccessDenied result; later backup jobs succeeded.

On 18 December 2026, a restore job completed successfully in four minutes to `securecloud-restore-test-20261218`. Six objects were restored, and `backup-test.txt` was downloaded and its contents checked.

## Terraform adoption

Five existing S3 resources were imported into the original operational Terraform workspace:

- `aws_s3_bucket.securecloud`
- `aws_s3_bucket_versioning.securecloud`
- `aws_s3_bucket_server_side_encryption_configuration.securecloud`
- `aws_s3_bucket_public_access_block.securecloud`
- `aws_s3_bucket_ownership_controls.securecloud`

The 20 December 2026 plan refreshed all five resources and returned:

> No changes. Your infrastructure matches the configuration.

This verifies that the imported resources matched the Terraform configuration at that time. No apply was needed.

**Important workspace distinction:** the original local `SecureCloud-Terraform/s3` directory contains the operational state. The GitHub `terraform/s3` directory is a reusable source copy only. Do not create a second independent state to manage the same live bucket.

Terraform source: [terraform/s3](terraform/s3/)

## Selected evidence

### Monitoring

![CloudWatch deletion alarm](evidence/screenshots/cloudwatch-alarm-state.webp)

![SNS deletion alert email](evidence/screenshots/deletion-alert-email.webp)

### Backup and recovery

![AWS Backup recovery points](evidence/screenshots/s3-backup-recovery-points.webp)

![Protected resource and last backup](evidence/screenshots/backup-restore-verification.webp)

![Restored S3 object inventory](evidence/screenshots/backup-job-evidence.webp)

### Terraform

![Terraform no-change plan](evidence/screenshots/terraform-no-change-plan.png)

The screenshot folder intentionally contains only selected evidence that could be accurately matched to its content. Refer to [the evidence tracker](EVIDENCE.md) for the full implementation and test record, and [the screenshot index](evidence/screenshots/README.md) for the exact scope of each image.

## Repository guide

- [Evidence and verification tracker](EVIDENCE.md)
- [Screenshot evidence index](evidence/README.md)
- [Terraform plan verification record](evidence/terraform-no-changes-plan-2026-12-20.md)
- [Terraform source](terraform/s3/)
- [Architecture source](architecture.mmd)

## Limitations and honest reporting

- One initial AWS Backup job failed with AccessDenied; subsequent backup jobs succeeded and the restore test completed.
- The backup rule uses seven-day retention; no cold-storage transition was configured.
- Continuous backup and malware scanning were not enabled.
- S3 lifecycle, replication and server access logging were not configured.
- The Terraform source published to GitHub is not a second active state manager.
- The retained screenshot set is selective and does not independently show every configured control. See the evidence tracker for the distinction between tested/configured items and retained visual proof.

## Final status

Core implementation, deletion alert test, backup/recovery test, original Terraform state adoption, no-change plan and source-code publication are complete. Remaining portfolio work is a final account-identifier privacy review of the retained images and an AWS cost/resource review.
