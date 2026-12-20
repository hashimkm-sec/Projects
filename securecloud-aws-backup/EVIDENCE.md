# SecureCloud — Evidence and Verification Tracker

This tracker distinguishes configuration, successful tests, and public evidence publication. The screenshot files are stored under [evidence/screenshots](evidence/screenshots/).

## 1. IAM and access control

| Control / test | Evidence | Status |
|---|---|---|
| IAM role `SecureCloud-Backup-Role` | Role and trust relationship reviewed | Configured |
| IAM user `securecloud-operator` | Console access and MFA configured | Configured |
| AssumeRole policy | User permitted to assume the project role | Configured |
| STS identity and role assumption | Successful CLI identity and AssumeRole operations recorded | Tested |
| Scoped S3 permissions | Upload/download succeeded; bucket listing denial was observed during earlier least-privilege testing | Tested |

Screenshots: [IAM user](evidence/screenshots/iam-user-and-access-setup.png), [IAM policy](evidence/screenshots/iam-policy-configuration.png), [role policy review](evidence/screenshots/iam-role-policy-review.png).

## 2. S3 security

| Control | Verified result | Status |
|---|---|---|
| Bucket | Project bucket in ap-south-2 | Verified |
| Versioning | Enabled | Verified |
| Default encryption | SSE-S3 (AES256) | Verified |
| Bucket Key setting | Enabled in observed bucket properties | Verified |
| Block Public Access | All four settings enabled | Verified |
| Object Ownership | BucketOwnerEnforced; ACLs disabled | Verified |

Screenshots: [versioning](evidence/screenshots/s3-versioning-properties.webp), [encryption](evidence/screenshots/s3-encryption-properties.webp).

## 3. CloudTrail, CloudWatch and SNS

| Component / test | Evidence | Status |
|---|---|---|
| CloudTrail trail | `securecloud-backup-audit-trail` | Configured |
| CloudWatch log group | `/aws/cloudtrail/securecloud-backup` | Configured |
| S3 data events | Object-level activity records inspected | Tested |
| Deletion metric filter | `S3ObjectDeletionFilter` matches S3 DeleteObject events | Configured |
| Metric | `SecureCloudBackup/S3Security/S3ObjectDeletions` | Configured |
| Alarm | `SecureCloudBackup-S3ObjectDeletion-Alarm` | Configured |
| SNS topic | `SecureCloudBackup-Alerts` | Configured |
| Email subscription | Confirmed | Verified |
| End-to-end deletion alert | Controlled deletion moved alarm into ALARM | Tested |
| Email delivery | Actual SNS email received on 16 December 2026 | Tested |

Screenshots: [SNS subscription](evidence/screenshots/sns-subscription-evidence.png), [CloudWatch alarm](evidence/screenshots/cloudwatch-alarm-state.webp), [deletion alert email](evidence/screenshots/deletion-alert-email.webp).

## 4. AWS Backup and recovery

### Observed plan configuration

| Setting | Value |
|---|---|
| Backup plan | `SecureCloud-Daily-S3-Backup` |
| Backup rule | `Daily-S3-Backup` |
| Frequency | Daily |
| Scheduled time | 12:30 AM Asia/Calcutta (UTC+05:30) |
| Start window | 8 hours |
| Completion window | 7 days |
| Retention | 7 days |
| Vault | Default |
| Continuous backup | Disabled |
| Cold storage transition | Not enabled |
| Malware scan mode | None |
| Backup ACLs | Disabled |
| Backup object tags | Enabled |

### Test outcomes

| Test / observation | Result | Status |
|---|---|---|
| Recovery points | Five completed recovery points visible in Default vault | Verified |
| Backup plan history | Three completed jobs and one earlier AccessDenied failure shown | Verified |
| Subsequent backup jobs | Successful jobs recorded after initial failure | Tested |
| Restore operation | Completed in four minutes on 18 December 2026 | Tested |
| Restore destination | `securecloud-restore-test-20261218` | Verified |
| Restored content | Six objects restored; `backup-test.txt` downloaded and content checked | Tested |

Screenshots: [recovery points](evidence/screenshots/s3-backup-recovery-points.webp), [backup jobs](evidence/screenshots/backup-job-evidence.webp), [restore job](evidence/screenshots/restore-job-completed.webp), [restore verification](evidence/screenshots/backup-restore-verification.webp).

The initial AccessDenied job is retained in the record for transparency. Later jobs succeeded and the recovery test was successful. The completed restore test does not need to be repeated for documentation.

## 5. Terraform and GitHub

| Item | Result | Status |
|---|---|---|
| Original operational state | Five S3 resource addresses listed | Verified |
| Resource import | Existing bucket and four related S3 configuration resources imported | Verified |
| Formatting | `terraform fmt -check` passed | Verified |
| Initialization | AWS provider initialized in published source copy | Verified |
| Validation | `terraform validate` passed in published source copy | Verified |
| Original workspace plan | Refreshed five resources and returned no changes on 20 Dec 2026 | Verified |
| Terraform source | Reusable S3 source published under `terraform/s3/` | Published |
| README and architecture | Published | Published |
| Screenshot evidence | 15 image files present under evidence/screenshots | Published |

Plan record: [Terraform no-change plan — 20 December 2026](evidence/terraform-no-changes-plan-2026-12-20.md).

**State safety:** the original local `SecureCloud-Terraform/s3` workspace is authoritative and contains the imported state. The published GitHub Terraform folder is source-only. Do not initialize a second independent state to manage the same live S3 resources.

## 6. Not configured / not claimed

The recorded checks did not show:
- S3 lifecycle configuration.
- S3 replication configuration.
- S3 server access logging.
- S3 EventBridge notification configuration.
- S3 bucket tags.

These are explicitly excluded from project capability claims.

## 7. Screenshot inventory

| File | Purpose |
|---|---|
| [s3-versioning-properties.webp](evidence/screenshots/s3-versioning-properties.webp) | S3 versioning |
| [s3-encryption-properties.webp](evidence/screenshots/s3-encryption-properties.webp) | Default encryption |
| [s3-backup-recovery-points.webp](evidence/screenshots/s3-backup-recovery-points.webp) | Backup vault and recovery points |
| [iam-user-and-access-setup.png](evidence/screenshots/iam-user-and-access-setup.png) | IAM user and access setup |
| [iam-policy-configuration.png](evidence/screenshots/iam-policy-configuration.png) | IAM policy |
| [iam-role-policy-review.png](evidence/screenshots/iam-role-policy-review.png) | Role/policy review |
| [sns-subscription-evidence.png](evidence/screenshots/sns-subscription-evidence.png) | SNS subscription |
| [deletion-alert-email.webp](evidence/screenshots/deletion-alert-email.webp) | Actual deletion alert email |
| [cloudwatch-alarm-state.webp](evidence/screenshots/cloudwatch-alarm-state.webp) | CloudWatch alarm state |
| [restore-job-completed.webp](evidence/screenshots/restore-job-completed.webp) | Successful restore job |
| [backup-restore-verification.webp](evidence/screenshots/backup-restore-verification.webp) | Restore verification |
| [backup-job-evidence.webp](evidence/screenshots/backup-job-evidence.webp) | Backup job history |
| [terraform-no-change-plan.png](evidence/screenshots/terraform-no-change-plan.png) | Successful no-change plan |
| [terraform-state-and-validation.webp](evidence/screenshots/terraform-state-and-validation.webp) | Terraform state and validation |
| [screenshots README](evidence/screenshots/README.md) | Evidence handling and index |

## 8. Final quality and security review

- [x] Core AWS configuration and validation documented.
- [x] Deletion alert and email delivery test documented.
- [x] Backup and restore test documented.
- [x] Terraform state and no-change plan documented.
- [x] Screenshot files committed to GitHub.
- [x] README and evidence index link to the image files.
- [ ] Manually inspect each image at full size for exposed account IDs, personal email addresses, account display names or other unnecessary identifiers.
- [ ] Confirm no credentials, access keys, secret keys, session tokens or MFA secrets are visible. Never publish these.
- [ ] Review AWS billing and remove only resources that are no longer needed after confirming project requirements.
- [ ] Final public repository review.

Do not repeat successful deletion-alert or restore tests merely to produce more screenshots. Use the existing evidence.
