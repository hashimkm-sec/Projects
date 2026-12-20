# Evidence and Verification Tracker

Screenshot register: [evidence/README.md](evidence/README.md). The register identifies the screenshots supplied in the project conversation and clearly marks binary publication as pending; it does not claim those images are already in GitHub.

This document records the implementation and testing evidence for SecureCloud – Secure S3 Storage, Automated Backup & Security Monitoring. Status labels distinguish configured resources from capabilities that have been tested or verified.

## 1. IAM and Access Control

| Area | Evidence observed | Status |
|---|---|---|
| IAM role | `SecureCloud-Backup-Role` created with trust allowing `securecloud-operator` to assume it | Configured |
| IAM user | Console access, MFA and scoped AssumeRole policy | Configured |
| STS authentication | Successful `get-caller-identity` and AssumeRole operations | Tested |
| S3 permissions | Scoped S3 access configured through customer-managed policy; upload/download succeeded in earlier tests | Tested |

## 2. S3 Storage Security

| Area | Evidence observed | Status |
|---|---|---|
| Main S3 bucket | Existing project bucket created December 8, 2026 | Verified |
| Versioning | Enabled and represented in Terraform state | Verified |
| Default encryption | SSE-S3 (AES256); Bucket Key setting enabled in the observed configuration | Verified |
| Block Public Access | All four settings enabled | Verified |
| Object Ownership | `BucketOwnerEnforced` | Verified |
| Terraform adoption | Five existing S3 resources imported into the original Terraform workspace | Verified |
| Terraform plan | Saved plan reported no changes against the imported resources | Verified |

## 3. CloudTrail and Security Monitoring

| Area | Evidence observed | Status |
|---|---|---|
| CloudTrail trail | `securecloud-backup-audit-trail` | Configured |
| CloudWatch log group | `/aws/cloudtrail/securecloud-backup` | Configured |
| S3 data events | Object-level activity records inspected | Tested |
| Deletion metric filter | `S3ObjectDeletionFilter` matches S3 `DeleteObject` events | Configured |
| Metric | `S3ObjectDeletions` in `SecureCloudBackup/S3Security` | Configured |
| CloudWatch alarm | `SecureCloudBackup-S3ObjectDeletion-Alarm` | Configured |
| SNS topic | `SecureCloudBackup-Alerts` | Configured |
| SNS subscription | Email subscription confirmed | Verified |
| End-to-end deletion alert | Controlled deletion caused the alarm to transition to ALARM | Tested |
| Email notification | Actual SNS alarm notification received by email on December 16, 2026 | Tested |

## 4. AWS Backup and Recovery

### Backup plan configuration

| Setting | Observed value |
|---|---|
| Backup plan | `SecureCloud-Daily-S3-Backup` |
| Backup rule | `Daily-S3-Backup` |
| Frequency | Daily |
| Scheduled time | 12:30 AM Asia/Calcutta (UTC+05:30) |
| Start window | 8 hours |
| Completion window | 7 days |
| Total retention | 1 week (7 days) |
| Backup vault | Default |
| Resource assignment | `SecureCloud-S3-Bucket-Assignment` |
| Continuous backup | Disabled |
| Cold storage transition | Not enabled |
| Malware scan mode | None |

### Backup and restore evidence

| Area | Evidence observed | Status |
|---|---|---|
| Recovery points | Five completed recovery points visible in the Default vault | Verified |
| Backup job history | Three completed jobs and one earlier failed job (Access denied) shown in plan history | Verified |
| Later backup activity | Subsequent successful backup jobs were recorded | Tested |
| Restore job | Restore job completed successfully in 4 minutes on December 18, 2026 | Tested |
| Restore destination | `securecloud-restore-test-20261218` | Verified |
| Restored objects | Six objects restored; `backup-test.txt` downloaded and its contents checked | Tested |

The earlier AccessDenied backup job is retained in the project history for transparency. It was followed by successful backup jobs and a successful restore.

### Backup configuration limitations

The observed plan settings show:
- Cold storage transition not enabled.
- Continuous backup disabled.
- Malware scan mode set to None.
- Backup ACLs disabled.
- Backup object tags enabled.
- Backup indexes not enabled.

These settings are documented as limitations, not claimed project capabilities.

## 5. Terraform and GitHub

| Area | Evidence observed | Status |
|---|---|---|
| Terraform formatting | `terraform fmt` completed successfully | Verified |
| Terraform initialization | AWS provider initialized successfully in the publishing copy | Verified |
| Terraform validation | `terraform validate` succeeded | Verified |
| Original Terraform state | Five S3 resources imported in the original workspace | Verified |
| Saved Terraform plan | No changes reported against imported resources on 20 December 2026; see [plan verification record](evidence/terraform-no-changes-plan-2026-12-20.md) | Verified |
| GitHub documentation | README, architecture source and evidence tracker published | Published |
| Terraform source | Reusable S3 Terraform configuration published | Published |

The original operational Terraform workspace and the published GitHub clone are separate directories. The original workspace contains the imported state. The publishing clone is a source-code copy and must not independently manage the same AWS resources using a separate state.

## 6. Observed Absence / Not Configured

The following were not observed as configured during recorded checks:
- S3 lifecycle configuration.
- S3 replication configuration.
- S3 bucket tags.
- S3 server access logging configuration.
- S3 notification configuration (EventBridge configuration was empty).

These are not automatically failures and are not claimed as implemented project features.

## 7. Final Publication Checklist

| Item | Status | Notes |
|---|---|---|
| Core AWS configuration | Complete | S3, IAM, CloudTrail, CloudWatch, SNS and AWS Backup configuration documented |
| Deletion alert end-to-end test | Complete | Alarm transition and actual SNS email receipt recorded on 16 Dec 2026 |
| Backup and recovery test | Complete | Successful restore and six restored objects verified on 18 Dec 2026 |
| Terraform state adoption | Complete | Five existing S3 resources imported in the original operational workspace |
| Terraform plan | Complete | No-change plan verified on 20 Dec 2026; no apply performed |
| Terraform source publication | Complete | Reusable source published under `terraform/s3/` |
| README and architecture | Published | Project overview, implementation, limitations and architecture source are in the repository |
| Screenshot binary publication | Pending | Original screenshots are present in the project conversation evidence, but not yet committed as image files in this repository |
| Final cost/security review | Pending | Review AWS spend and remove any unnecessary resources only after confirming project requirements |
| Final repository review | Pending | Check links, image rendering and public-facing information after evidence upload |

The original Terraform workspace remains the authoritative state. The publishing clone is source-only; do not initialize a second independent state to manage the same live S3 resources.

## 8. Security and Publication Checklist

- [x] Public Terraform source uses a placeholder bucket name; no live bucket name is embedded in the published example variable file.
- [x] `.gitignore` excludes Terraform state, saved plans, local variable files, credentials and key material.
- [x] Previously completed deletion alert and restore tests are documented; no repeat test is required for publication.
- [ ] Redact AWS account identifiers and personal account display names from screenshots before upload.
- [ ] Redact access key IDs, secret keys, session tokens and MFA details (never publish credentials).
- [ ] Redact personal email addresses and unnecessary source IP addresses.
- [ ] Remove unnecessary request IDs, host IDs, console URLs and other identifiers.
- [ ] Upload only selected, readable, redacted screenshots; avoid uploading hundreds of near-duplicate captures.
- [ ] Verify each uploaded image renders and its evidence-register link works.

**Important:** Completed deletion-alert and recovery tests must not be repeated merely to update this document. Their previously recorded evidence is the basis for the completed statuses above.
