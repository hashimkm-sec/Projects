# SecureCloud — Professional Evidence Collection

This collection is organized for a professional AWS security portfolio.
It contains selected screenshots from the project conversation, grouped by the claims they support.

## Important publication safety

**Review every image before making it public.** Screenshots can contain account IDs, IAM usernames, bucket names, ARNs, email addresses, browser profile names, timestamps, or other identifying details. This pack is an organized evidence collection, not a guarantee that every image is fully redacted.

Never publish access keys, secret keys, session tokens, MFA codes, recovery codes, or private email content. Redact account identifiers and personal details that are not needed to prove the technical result.

## Evidence index

### 01-s3-security
- `01-s3-security/s3-versioning-properties.webp` — S3 bucket properties / versioning evidence
- `01-s3-security/s3-encryption-properties.webp` — S3 default encryption evidence
- `01-s3-security/s3-backup-recovery-points.webp` — Backup vault and recovery-point overview

### 02-iam-access-control
- `02-iam-access-control/iam-user-and-access-setup.png` — IAM setup evidence from the 9 December work
- `02-iam-access-control/iam-policy-configuration.png` — IAM policy configuration evidence
- `02-iam-access-control/iam-role-policy-review.png` — Role/policy review capture

### 03-audit-monitoring
- `03-audit-monitoring/sns-subscription-evidence.png` — SNS subscription configuration evidence
- `03-audit-monitoring/deletion-alert-email.webp` — Actual deletion alert email evidence
- `03-audit-monitoring/cloudwatch-alarm-state.webp` — CloudWatch alarm state evidence

### 04-backup-recovery
- `04-backup-recovery/restore-job-completed.webp` — Successful AWS Backup restore job
- `04-backup-recovery/backup-restore-verification.webp` — Restore workflow verification capture
- `04-backup-recovery/backup-job-evidence.webp` — AWS Backup job evidence

### 05-terraform
- `05-terraform/terraform-no-change-plan.png` — Successful Terraform plan reporting no changes
- `05-terraform/terraform-state-and-validation.webp` — Terraform state/configuration evidence

## Evidence coverage and known status

| Area | Evidence represented | Status based on project record |
|---|---|---|
| S3 security | Versioning, encryption and bucket properties | Configured and verified during project work |
| IAM | User, role and policy setup captures | IAM role assumption and scoped S3 access were tested; redact identifiers |
| Audit and monitoring | SNS subscription, CloudWatch alarm, alert email | Deletion alert reached ALARM and email was received on 16 Dec 2026 |
| Backup and recovery | Backup job, recovery and restore captures | Successful backups and restore were verified; six restored objects recorded |
| Terraform | State/configuration and successful plan | Five existing S3 resources imported in original workspace; 20 Dec plan reported no changes |

## Evidence not to fabricate

- Do not claim that a screenshot exists for a feature unless it is present in this collection or separately captured.
- Do not claim S3 access logging, replication, lifecycle rules, or S3 EventBridge notifications were configured; the project record says these were not configured.
- Do not describe the published Terraform clone as managing live resources. The original workspace is authoritative; the publishing clone is source-only.
- The failed initial AWS Backup job should remain documented as an earlier issue, alongside later successful jobs.

## Suggested GitHub destination

Upload the folders and this `README.md` under:
`securecloud-aws-backup/evidence/screenshots/`

Keep the folder names and filenames unchanged so the evidence tracker can link to them.