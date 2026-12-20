# SecureCloud — Evidence and Verification Tracker

This tracker distinguishes configuration, successful tests, and public evidence publication. The retained screenshot files are stored under [evidence/screenshots](evidence/screenshots/).

## 1. IAM and access control

| Control / test | Evidence | Status |
|---|---|---|
| IAM role `SecureCloud-Backup-Role` | Role and trust relationship reviewed during project work | Configured |
| IAM user `securecloud-operator` | Console access and MFA configured | Configured |
| AssumeRole policy | User permitted to assume the project role | Configured |
| STS identity and role assumption | Successful CLI identity and AssumeRole operations recorded | Tested |
| Scoped S3 permissions | Upload/download succeeded; bucket listing denial was observed during earlier least-privilege testing | Tested |

The original IAM screenshots were removed from this public evidence folder because they were either incorrectly labelled or exposed account-specific resource identifiers. The configuration and test record above is retained as a project record; it is not represented as a current screenshot gallery.

## 2. S3 security

| Control | Verified result | Status |
|---|---|---|
| Bucket | Project bucket in ap-south-2 | Verified |
| Versioning | Enabled | Verified |
| Default encryption | SSE-S3 (AES256) | Verified |
| Bucket Key setting | Enabled in observed bucket properties | Verified |
| Block Public Access | All four settings enabled | Verified |
| Object Ownership | BucketOwnerEnforced; ACLs disabled | Verified |

The former versioning and encryption image filenames did not match their actual contents, so those files were removed rather than presented as proof of the wrong setting. The current public screenshot set does not contain dedicated versioning/encryption property screenshots.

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

The previous screenshot files were removed because their contents did not reliably match their labels. No visual screenshots are currently published for this section.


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

The previous screenshot files were removed because their contents did not reliably match their labels. No visual screenshots are currently published for this section.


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
| Screenshot evidence | No original screenshot files currently published; chronological audit index added | Pending |

Plan record: [Terraform no-change plan — 20 December 2026](evidence/terraform-no-changes-plan-2026-12-20.md). The retained terminal image shows the no-change result and also includes the local working path and project bucket identifier; assess whether that level of identifier exposure is acceptable before sharing broadly.

**State safety:** the original local `SecureCloud-Terraform/s3` workspace is authoritative and contains the imported state. The published GitHub Terraform folder is source-only. Do not initialize a second independent state to manage the same live S3 resources.

## 6. Not configured / not claimed

The recorded checks did not show:
- S3 lifecycle configuration.
- S3 replication configuration.
- S3 server access logging.
- S3 EventBridge notification configuration.
- S3 bucket tags.

These are explicitly excluded from project capability claims.

## 7. Screenshot status

The screenshot folder is intentionally empty. All previously published screenshot files were removed because filename/content mismatches made them unsuitable as recruiter-facing evidence. New screenshots must be checked individually before publication.


## 8. Final quality and security review

- [x] Core AWS configuration and validation documented.
- [x] Deletion alert and email delivery test documented.
- [x] Backup and restore test documented.
- [x] Terraform state and no-change plan documented.
- [x] Previously published screenshot files removed after filename/content mismatch audit.
- [x] Unrelated billing screenshot removed.
- [x] Mislabelled or account-identifier-heavy IAM screenshots removed.
- [ ] Capture and verify new screenshots only if reliable originals are available; redact account identifiers and local usernames.
- [ ] Confirm no credentials, access keys, secret keys, session tokens or MFA secrets are visible. Never publish these.
- [ ] Review AWS billing and remove only resources that are no longer needed after confirming project requirements.
- [ ] Final public repository review.

Do not repeat successful deletion-alert or restore tests merely to produce more screenshots. Use the existing evidence.
