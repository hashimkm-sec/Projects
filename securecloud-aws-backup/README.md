# SecureCloud — Secure S3 Storage, Automated Backup & Security Monitoring

A hands-on AWS security engineering project that combines secure object storage, IAM role-based access, audit logging, deletion detection, email alerting, backup and recovery, and Terraform.

**Status:** Core implementation and validation are complete. Terraform source, architecture, verification records and a curated 12-image evidence gallery are published.

## Project outcomes

- Secured an Amazon S3 bucket with versioning, SSE-S3 default encryption, Block Public Access and BucketOwnerEnforced ownership.
- Configured an MFA-protected IAM operator and an assumable least-privilege project role; STS role assumption was tested.
- Enabled CloudTrail management events and S3 object-level data events, with delivery to CloudWatch Logs.
- Created a CloudWatch metric filter and alarm for S3 object-deletion events.
- Verified end-to-end alerting: a controlled deletion moved the alarm to ALARM and an SNS email notification was received.
- Configured a daily AWS Backup rule and completed a restore test.
- Imported five existing S3 resources into the original Terraform state and verified a no-change plan.
- Published reusable Terraform source and redacted project evidence.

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

See the [architecture source](architecture.mmd).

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

## S3 security controls

| Control | Configuration |
|---|---|
| Versioning | Enabled |
| Default encryption | SSE-S3 (AES256) |
| S3 Bucket Key | Enabled in the observed bucket configuration |
| Block Public Access | All four settings enabled |
| Object ownership | BucketOwnerEnforced; ACLs disabled |

The project does not claim SSE-KMS encryption. SSE-S3 is the configured default encryption method.

## Deletion detection and notification

The CloudTrail trail `securecloud-backup-audit-trail` records S3 object-level data events and sends logs to `/aws/cloudtrail/securecloud-backup`.

The `S3ObjectDeletionFilter` metric filter publishes the `S3ObjectDeletions` metric in the `SecureCloudBackup/S3Security` namespace. The `SecureCloudBackup-S3ObjectDeletion-Alarm` alarm notifies the `SecureCloudBackup-Alerts` SNS topic.

**End-to-end test:** On 16 December 2026, a controlled S3 object deletion generated the metric, moved the CloudWatch alarm into ALARM, and produced an actual SNS email notification. The gallery includes the alarm state, confirmed subscription and received notification.

## Backup and recovery

Backup plan: `SecureCloud-Daily-S3-Backup`  
Rule: `Daily-S3-Backup`

| Setting | Observed value |
|---|---|
| Frequency | Daily |
| Scheduled time | 12:30 AM Asia/Calcutta (UTC+05:30) |
| Start window | 8 hours |
| Completion window | 7 days |
| Retention | 7 days |
| Vault | Default |

The recorded plan history includes an initial AccessDenied failure followed by successful backup jobs. Five completed recovery points were visible during the recorded review.

On 18 December 2026, a restore job completed in four minutes to `securecloud-restore-test-20261218`. Six objects were visible in the destination. The restored `backup-test.txt` object was downloaded and its contents checked.

## Terraform adoption

Five existing S3 resources were imported into the original operational Terraform workspace:

- `aws_s3_bucket.securecloud`
- `aws_s3_bucket_versioning.securecloud`
- `aws_s3_bucket_server_side_encryption_configuration.securecloud`
- `aws_s3_bucket_public_access_block.securecloud`
- `aws_s3_bucket_ownership_controls.securecloud`

The 20 December 2026 plan refreshed all five resources and returned:

> No changes. Your infrastructure matches the configuration.

This is a plan-only verification; no apply was needed.

**State safety:** The original local `SecureCloud-Terraform/s3` workspace contains the operational state. The GitHub `terraform/s3` directory is a source-only publishing copy. Do not initialize a second independent state to manage the same live bucket.

See [Terraform source](terraform/s3/) and the [plan verification record](evidence/terraform-no-changes-plan-2026-12-20.md).

## Evidence gallery

The [screenshots folder](evidence/screenshots/) contains 12 selected, redacted images. Each filename is mapped to its original source and a narrowly scoped claim in the [screenshot evidence ledger](evidence/SCREENSHOT_EVIDENCE_LEDGER.csv).

The gallery covers:
1. S3 versioning, default encryption, Block Public Access and object ownership.
2. AWS Backup daily rule configuration.
3. Confirmed SNS email subscription and CloudWatch deletion alarm state.
4. Actual alarm email received.
5. Completed restore, six restored objects and a checked test-file content.
6. Terraform no-change plan.

The gallery is selective, not a complete screen-by-screen record. IAM role policies, STS tests, CloudTrail setup and the metric-filter configuration are documented in the verification tracker but do not have dedicated images in this gallery.

See [EVIDENCE.md](EVIDENCE.md) for the full configuration and test tracker.

## Scope and limitations

- One initial AWS Backup job failed with AccessDenied; later backup jobs succeeded and the restore test completed.
- Backup retention is seven days; no cold-storage transition was configured.
- Continuous backup and malware scanning were not enabled.
- S3 lifecycle expiration, replication and server access logging were not configured.
- The Terraform source published to GitHub is not a second active state manager.
- The project is a practical learning portfolio, not a production security reference architecture or compliance certification.

## Final status

Core AWS configuration, deletion-alert delivery, backup/recovery validation, Terraform import and no-change planning, documentation and curated evidence publication are complete. A final AWS cost/resource review should be completed before leaving project resources running.
