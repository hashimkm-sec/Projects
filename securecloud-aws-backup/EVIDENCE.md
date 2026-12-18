# Evidence and Verification Tracker

This document records the implementation and testing evidence for SecureCloud – Secure S3 Storage, Automated Backup & Security Monitoring.

## 1. Verified Implementation and Testing

| Area | Evidence observed | Status |
|---|---|---|
| IAM role | `SecureCloud-Backup-Role` created with trust allowing `securecloud-operator` to assume it | Configured |
| IAM user | Console access, MFA and scoped AssumeRole policy | Configured |
| STS authentication | Successful `get-caller-identity` and AssumeRole operations | Tested |
| S3 bucket | Existing bucket imported into Terraform state | Verified |
| S3 versioning | Enabled and represented in Terraform state | Verified |
| S3 encryption | SSE-S3 AES256 with Bucket Key enabled | Verified |
| Public access block | All four public access block settings enabled | Verified |
| Object ownership | `BucketOwnerEnforced` | Verified |
| Terraform | Formatting, initialization and validation successful | Verified |
| Terraform state | Five S3 resources imported into original workspace | Verified |
| Terraform plan | Saved plan reported no infrastructure changes | Verified |
| CloudTrail | Trail and CloudWatch Logs integration configured; event records inspected | Configured / Tested |
| S3 data events | S3 object-level activity records observed | Tested |
| CloudWatch Logs | CloudTrail log group and log streams inspected | Verified |
| Deletion metric filter | Filter configured for S3 `DeleteObject` events | Configured |
| CloudWatch alarm | Deletion metric threshold and SNS action configured | Configured |
| SNS subscription | Email subscription confirmed | Verified |
| Deletion alert | Controlled deletion triggered the alarm | Tested |
| Email notification | Actual SNS alarm notification received by email | Tested |
| AWS Backup | Backup plan and successful backup jobs observed | Tested |
| Recovery operation | Six objects successfully restored on 18 December 2026 | Tested |
| Recovery verification | Restored `backup-test.txt` downloaded and its contents checked | Verified |
| GitHub documentation | README, architecture source and evidence tracker published | Published |
| Terraform source | Reusable S3 Terraform configuration published | Published |

## 2. Observed Absence / Not Configured

The following features were not observed as configured during the recorded checks:

- S3 lifecycle configuration.
- S3 replication configuration.
- S3 bucket tags.
- S3 server access logging configuration.
- S3 notification configuration (EventBridge configuration was empty).

These are not automatically failures and are not claimed as implemented project features.

## 3. Remaining Work

- [ ] Complete final review of the original Terraform workspace and published source.
- [ ] Confirm the GitHub documentation accurately reflects the implemented architecture.
- [ ] Complete final security and AWS cost review.
- [ ] Review and sanitize project screenshots and supporting evidence.
- [ ] Perform final GitHub repository review.

## 4. Security and Publication Checklist

- [ ] Remove unnecessary AWS account identifiers.
- [ ] Redact access key IDs, secret keys, session tokens and MFA details.
- [ ] Redact personal email addresses and unnecessary source IP addresses.
- [ ] Remove unnecessary request IDs, host IDs, console URLs, and other unnecessary identifiers.
- [ ] Never commit Terraform state files, saved plan files or raw credential exports.
- [ ] Verify `.gitignore` excludes sensitive and local Terraform files.

**Important:** Completed deletion-alert and recovery tests must not be repeated merely to update this document. Their previously recorded evidence is the basis for the completed statuses above.