# SecureCloud — Secure S3 Storage, Backup & Security Monitoring

A hands-on AWS cloud security project combining protected object storage, role-based access, audit logging, deletion-event detection, email alerting, backup recovery and Terraform.

> **Project status:** Completed — implementation, functional validation, Terraform state verification and portfolio documentation are published.

## At a glance

| Area | Implementation |
|---|---|
| Cloud region | Asia Pacific (Hyderabad), `ap-south-2` |
| Storage | Amazon S3 |
| Identity and access | AWS IAM, MFA, STS AssumeRole |
| Audit logging | AWS CloudTrail |
| Detection and monitoring | Amazon CloudWatch Logs, metric filter and alarm |
| Notifications | Amazon SNS email subscription |
| Backup and recovery | AWS Backup |
| Infrastructure as Code | Terraform |
| Evidence | 12 selected, redacted screenshots and a claim-mapped evidence ledger |

## Project objectives

1. Protect an S3 bucket using practical storage security controls.
2. Use an MFA-protected operator identity and an assumable role with scoped permissions.
3. Record S3 object-level activity and detect object-deletion events.
4. Deliver an email notification when the deletion alarm is triggered.
5. Configure scheduled backups and verify that restored data is readable.
6. Import existing S3 resources into Terraform state and check configuration drift without applying changes.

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
  +----> AWS Backup --> Recovery points --> Restore test
  |
  +----> CloudTrail --> CloudWatch Logs
                            |
                            v
                    S3 deletion metric filter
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

The editable diagram source is available in [architecture.mmd](architecture.mmd).

## Implemented security controls

### Amazon S3

- Bucket versioning enabled.
- Default server-side encryption configured with **SSE-S3 (AES256)**.
- S3 Bucket Key enabled in the observed bucket configuration.
- S3 Block Public Access enabled.
- Object ownership set to **BucketOwnerEnforced**, with ACLs disabled.

**Encryption scope:** This project uses SSE-S3. It does not claim SSE-KMS encryption.

### IAM and role-based access

- Configured the `securecloud-operator` IAM user with console access and MFA.
- Configured the `SecureCloud-Backup-Role` role and trust relationship.
- Tested STS role assumption.
- Tested scoped S3 upload/download permissions and observed a bucket-list denial during least-privilege testing.

The detailed recorded checks are in [EVIDENCE.md](EVIDENCE.md). The public screenshot gallery does not contain dedicated IAM policy or STS screenshots.

### Audit logging, detection and alerting

- CloudTrail trail: `securecloud-backup-audit-trail`.
- CloudWatch log group: `/aws/cloudtrail/securecloud-backup`.
- S3 object-level data events were enabled and inspected.
- Metric filter: `S3ObjectDeletionFilter`.
- Metric: `SecureCloudBackup/S3Security/S3ObjectDeletions`.
- Alarm: `SecureCloudBackup-S3ObjectDeletion-Alarm`.
- SNS topic: `SecureCloudBackup-Alerts`.

**End-to-end test:** A controlled S3 object deletion on 16 December 2026 caused the CloudWatch alarm to enter ALARM and an AWS alarm email was received. The evidence gallery includes the alarm state, confirmed subscription and received notification.

## Backup and recovery validation

Backup plan: `SecureCloud-Daily-S3-Backup`  
Rule: `Daily-S3-Backup`

| Setting | Observed configuration |
|---|---|
| Frequency | Daily |
| Scheduled time | 12:30 AM Asia/Calcutta (UTC+05:30) |
| Start window | 8 hours |
| Completion window | 7 days |
| Retention | 7 days |
| Backup vault | Default |

The recorded history includes an initial AccessDenied backup-job failure followed by successful jobs. Five completed recovery points were visible during the recorded review.

On 18 December 2026, a restore job completed in four minutes to `securecloud-restore-test-20261218`. Six objects were visible in the destination, and the restored `backup-test.txt` file was downloaded and its contents checked.

## Terraform adoption and state safety

Five existing S3 resources were imported into the original operational Terraform workspace:

- `aws_s3_bucket.securecloud`
- `aws_s3_bucket_versioning.securecloud`
- `aws_s3_bucket_server_side_encryption_configuration.securecloud`
- `aws_s3_bucket_public_access_block.securecloud`
- `aws_s3_bucket_ownership_controls.securecloud`

On 20 December 2026, a plan in the original workspace refreshed all five resources and reported:

> No changes. Your infrastructure matches the configuration.

This was a **plan-only** verification; no apply was run.

**Important state distinction:** The original local `SecureCloud-Terraform/s3` workspace contains the operational state. The GitHub [terraform/s3](terraform/s3/) directory is a source-only publishing copy. Do not initialize a separate state in that published directory and use it to manage the same live bucket.

See the [Terraform verification record](evidence/terraform-no-changes-plan-2026-12-20.md) and [Terraform source README](terraform/s3/README.md).

## Evidence and verification

The [evidence/screenshots](evidence/screenshots/) folder contains **12 selected, redacted screenshots**. Each image is mapped to its original source and a narrowly scoped claim in the [screenshot evidence ledger](evidence/SCREENSHOT_EVIDENCE_LEDGER.csv).

The gallery covers:

1. S3 versioning.
2. S3 default encryption (SSE-S3).
3. S3 Block Public Access.
4. BucketOwnerEnforced object ownership.
5. AWS Backup daily rule configuration.
6. Confirmed SNS email subscription.
7. CloudWatch deletion alarm in ALARM state.
8. Actual alarm email received.
9. Completed AWS Backup restore job.
10. Six objects in the restore destination.
11. Restored test-file content check.
12. Terraform no-change plan.

The gallery is selective, not a complete chronological record. IAM policies, STS role assumption, CloudTrail setup and metric-filter creation are described in the written verification tracker but do not have dedicated gallery screenshots. See [EVIDENCE.md](EVIDENCE.md) for test details and evidence boundaries.

## Scope and limitations

The project does not claim the following capabilities:

- SSE-KMS encryption.
- Continuous AWS Backup.
- Cold-storage transition.
- Malware scanning.
- S3 lifecycle expiration or replication.
- S3 server access logging or EventBridge notifications.
- Full infrastructure provisioning through Terraform.
- Production-grade disaster recovery or compliance certification.

This is a practical learning portfolio project, not a production reference architecture. The evidence describes the AWS configuration and test outcomes observed at the time of capture.

## Repository contents

| Path | Purpose |
|---|---|
| [architecture.mmd](architecture.mmd) | Architecture diagram source |
| [EVIDENCE.md](EVIDENCE.md) | Configuration and test verification tracker |
| [evidence/](evidence/) | Screenshot ledger, audit notes and plan record |
| [evidence/screenshots/](evidence/screenshots/) | Curated screenshot gallery |
| [terraform/s3/](terraform/s3/) | Reusable S3 Terraform source and state-safety guidance |

## Final project status

**Project completed.** Core AWS security configuration, IAM/STS access testing, CloudTrail auditing, CloudWatch S3 deletion detection, SNS email alerting, AWS Backup configuration and restore validation, Terraform resource import and no-change planning, and project documentation have been completed. The architecture, Terraform source, verification records and curated evidence gallery are published in this repository.
