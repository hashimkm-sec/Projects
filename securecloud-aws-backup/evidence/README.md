# SecureCloud evidence library

This directory contains the selected screenshot evidence for the AWS project. The images were opened and checked against their filenames. Several incorrectly labelled images and an unrelated billing screenshot were removed.

## 1. Monitoring and notification

| Screenshot | What it demonstrates |
|---|---|
| [CloudWatch alarm state](screenshots/cloudwatch-alarm-state.webp) | Deletion alarm in ALARM state |
| [Deletion alert email](screenshots/deletion-alert-email.webp) | Actual SNS email notification for the deletion alarm |

## 2. Backup and recovery

| Screenshot | What it demonstrates |
|---|---|
| [Recovery points](screenshots/s3-backup-recovery-points.webp) | Five completed recovery points in the Default vault |
| [Protected resource](screenshots/backup-restore-verification.webp) | Protected S3 resource and last backup timestamp |
| [Restored object inventory](screenshots/backup-job-evidence.webp) | Six objects visible in the restored S3 bucket |

## 3. Terraform

| Screenshot | What it demonstrates |
|---|---|
| [Terraform no-change plan](screenshots/terraform-no-change-plan.png) | Plan refreshed five imported resources and reported no changes |

## Evidence not retained as screenshots

The project records IAM/MFA, S3 versioning/encryption/public-access settings, CloudTrail configuration and SNS subscription confirmation in the verification tracker. The previous image files carrying some of those labels did not actually show the claimed settings, so they were removed rather than misrepresented.

See [the evidence tracker](EVIDENCE.md) for the full configuration and test record.

## Privacy review before public sharing

The retained Terraform screenshot includes a project bucket identifier and local Windows path. AWS account IDs are not credentials, but they are account identifiers; decide whether to redact that image before wide public sharing. Inspect the remaining screenshots at full resolution for personal identifiers.

Never publish AWS access keys, secret keys, session tokens, MFA secrets or recovery codes. If a credential appears in an image, remove that image from public history and rotate the exposed credential as appropriate.
