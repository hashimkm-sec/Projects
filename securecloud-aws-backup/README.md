# SecureCloud — Secure S3 Storage, Automated Backup & Security Monitoring

A hands-on AWS security engineering project covering secure object storage, IAM access control, CloudTrail auditing, CloudWatch detection, SNS notifications, automated backups, recovery testing and Terraform adoption.

**Project status:** Core AWS implementation and its key validation tests are complete. Terraform source and documentation are published. Selected screenshot evidence is now present in the repository; a final visual redaction review remains important before sharing the repository widely.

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

## Evidence gallery

The screenshots below are selected project evidence. The evidence tracker explains what each image supports and records test status.

### S3 security

![S3 versioning](evidence/screenshots/s3-versioning-properties.webp)
![S3 encryption](evidence/screenshots/s3-encryption-properties.webp)

### IAM access control

![IAM user and access setup](evidence/screenshots/iam-user-and-access-setup.png)
![IAM policy configuration](evidence/screenshots/iam-policy-configuration.png)
![IAM role policy review](evidence/screenshots/iam-role-policy-review.png)

### Monitoring and notification

![SNS subscription](evidence/screenshots/sns-subscription-evidence.png)
![CloudWatch alarm](evidence/screenshots/cloudwatch-alarm-state.webp)
![Deletion alert email](evidence/screenshots/deletion-alert-email.webp)

### Backup and recovery

![Backup recovery points](evidence/screenshots/s3-backup-recovery-points.webp)
![Backup job evidence](evidence/screenshots/backup-job-evidence.webp)
![Restore job completed](evidence/screenshots/restore-job-completed.webp)
![Backup restore verification](evidence/screenshots/backup-restore-verification.webp)

### Terraform

![Terraform no-change plan](evidence/screenshots/terraform-no-change-plan.png)
![Terraform state and validation](evidence/screenshots/terraform-state-and-validation.webp)

## Repository guide

- [Evidence and verification tracker](EVIDENCE.md)
- [Screenshot evidence index](evidence/README.md)
- [Terraform plan verification record](evidence/terraform-no-changes-plan-2026-12-20.md)
- [Terraform source](terraform/s3/)
- [Architecture diagram source](architecture.mmd)

## Limitations and honest reporting

- One initial AWS Backup job failed with AccessDenied; subsequent backup jobs succeeded and the restore test completed.
- The backup rule uses seven-day retention; no cold-storage transition was configured.
- Continuous backup and malware scanning were not enabled.
- S3 lifecycle, replication and server access logging were not configured.
- The Terraform source published to GitHub is not a second active state manager.
- Screenshots should be visually reviewed for account identifiers, email addresses and other personal or sensitive details before public sharing. Never publish access keys, secret keys, session tokens or MFA secrets.

## Final status

Core implementation, deletion alert test, backup/recovery test, original Terraform state adoption, no-change plan and source-code publication are complete. Remaining portfolio work is a final screenshot privacy review and final repository/cost review.
