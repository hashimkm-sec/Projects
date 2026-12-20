# SecureCloud — Evidence and Verification Tracker

This tracker separates configured controls, observed test outcomes and retained public screenshots. The curated gallery is in [evidence/screenshots](evidence/screenshots/); the image-to-claim mapping is in the [screenshot evidence ledger](evidence/SCREENSHOT_EVIDENCE_LEDGER.csv).

## 1. IAM and access control

| Control / test | Recorded result | Status |
|---|---|---|
| IAM role `SecureCloud-Backup-Role` | Role and trust relationship reviewed during project work | Configured |
| IAM user `securecloud-operator` | Console access and MFA configured | Configured |
| AssumeRole policy | User permitted to assume the project role | Configured |
| STS identity and role assumption | Successful CLI identity and AssumeRole operations recorded | Tested |
| Scoped S3 permissions | Upload/download succeeded; bucket-list denial was observed during least-privilege testing | Tested |

No IAM screenshots are included in the current gallery. These results are retained as project records, not presented as current visual proof.

## 2. S3 security

| Control | Verified result | Status | Gallery |
|---|---|---|---|
| Project bucket | Bucket in ap-south-2 | Verified | — |
| Versioning | Enabled | Verified | [01](evidence/screenshots/01-s3-versioning-enabled.png) |
| Default encryption | SSE-S3 (AES256) | Verified | [02](evidence/screenshots/02-s3-default-encryption-sse-s3.png) |
| Bucket Key setting | Enabled in observed bucket properties | Verified | [02](evidence/screenshots/02-s3-default-encryption-sse-s3.png) |
| Block Public Access | “Block all public access” On; all four settings were confirmed in the project review | Verified | [03](evidence/screenshots/03-s3-block-public-access-enabled.png) |
| Object Ownership | BucketOwnerEnforced; ACLs disabled | Verified | [04](evidence/screenshots/04-s3-object-ownership-bucket-owner-enforced.png) |

The Block Public Access image shows the overall “Block all public access” control. It does not independently display each of the four individual toggles.

## 3. CloudTrail, CloudWatch and SNS

| Component / test | Recorded result | Status | Gallery |
|---|---|---|---|
| CloudTrail trail | `securecloud-backup-audit-trail` | Configured | — |
| CloudWatch log group | `/aws/cloudtrail/securecloud-backup` | Configured | — |
| S3 data events | Object-level activity records inspected | Tested | — |
| Deletion metric filter | `S3ObjectDeletionFilter` matches S3 DeleteObject events | Configured | — |
| Metric | `SecureCloudBackup/S3Security/S3ObjectDeletions` | Configured | — |
| Alarm | `SecureCloudBackup-S3ObjectDeletion-Alarm` | Configured | [07](evidence/screenshots/07-cloudwatch-s3-deletion-alarm-in-alarm-state.png) |
| SNS topic | `SecureCloudBackup-Alerts` | Configured | [06](evidence/screenshots/06-sns-email-subscription-confirmed.png) |
| Email subscription | Confirmed | Verified | [06](evidence/screenshots/06-sns-email-subscription-confirmed.png) |
| End-to-end deletion alert | Controlled deletion moved alarm into ALARM | Tested | [07](evidence/screenshots/07-cloudwatch-s3-deletion-alarm-in-alarm-state.png) |
| Email delivery | Actual SNS email received on 16 December 2026 | Tested | [08](evidence/screenshots/08-sns-cloudwatch-alarm-email-received.png) |

The gallery proves the displayed alarm state, confirmed subscription and received notification. It does not contain dedicated screenshots of the CloudTrail trail or metric-filter creation.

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

| Test / observation | Result | Status | Gallery |
|---|---|---|---|
| Backup rule | Daily schedule and windows observed | Verified | [05](evidence/screenshots/05-aws-backup-daily-rule-configuration.png) |
| Recovery points | Five completed recovery points visible in Default vault during review | Verified | — |
| Backup plan history | Three completed jobs and one earlier AccessDenied failure shown | Verified | — |
| Subsequent backup jobs | Successful jobs recorded after initial failure | Tested | — |
| Restore operation | Completed in four minutes on 18 December 2026 | Tested | [09](evidence/screenshots/09-aws-backup-restore-job-completed.png) |
| Restore destination | `securecloud-restore-test-20261218` | Verified | [10](evidence/screenshots/10-s3-restore-destination-six-objects.png) |
| Restored content | Six objects visible; `backup-test.txt` downloaded and contents checked | Tested | [10](evidence/screenshots/10-s3-restore-destination-six-objects.png), [11](evidence/screenshots/11-restored-backup-test-file-content-verified.png) |

The restore screenshots support job completion, the six-object listing and a checked test-file content. They do not prove that every restored object's contents were individually opened.

## 5. Terraform and GitHub

| Item | Result | Status | Gallery |
|---|---|---|---|
| Original operational state | Five S3 resource addresses listed | Verified | — |
| Resource import | Existing bucket and four related S3 configuration resources imported | Verified | — |
| Formatting | `terraform fmt -check` passed | Verified | — |
| Initialization | AWS provider initialized in published source copy | Verified | — |
| Validation | `terraform validate` passed in published source copy | Verified | — |
| Original workspace plan | Refreshed five resources and returned no changes on 20 December 2026 | Verified | [12](evidence/screenshots/12-terraform-plan-no-changes.png) |
| Terraform source | Reusable S3 source published under `terraform/s3/` | Published | — |
| README and architecture | Published | Published | — |
| Curated screenshot gallery | 12 selected images published and mapped in the ledger | Published | [screenshots](evidence/screenshots/) |

Plan record: [Terraform no-change plan — 20 December 2026](evidence/terraform-no-changes-plan-2026-12-20.md).

**State safety:** The original local `SecureCloud-Terraform/s3` workspace is authoritative and contains the imported state. The published GitHub Terraform folder is source-only. Do not initialize a second independent state to manage the same live S3 resources.

## 6. Not configured / not claimed

The recorded checks did not show:
- S3 lifecycle configuration.
- S3 replication configuration.
- S3 server access logging.
- S3 EventBridge notification configuration.
- S3 bucket tags.

These capabilities are excluded from project claims.

## 7. Evidence quality and publication

- [x] Core AWS configuration and validation documented.
- [x] Deletion-alert and email-delivery test documented.
- [x] Backup and restore test documented.
- [x] Terraform state and no-change plan documented.
- [x] Twelve selected screenshots uploaded with descriptive filenames.
- [x] Screenshot ledger maps each published image to its original source and supported claim.
- [x] Selected images were reviewed at full resolution and specified identifiers were redacted.
- [ ] Final public repository review for any remaining account-specific identifiers or secrets.
- [ ] Confirm no credentials, access keys, secret keys, session tokens or MFA secrets are present. Never publish these.
- [ ] Review AWS billing and remove only resources no longer required after confirming project needs.

The screenshot gallery is selective. Do not infer that an item without a screenshot was not implemented; equally, use the status and source notes above rather than claiming that every configuration item has a dedicated visual proof.

Do not repeat the successful deletion-alert or restore tests merely to create more screenshots.
