# SecureCloud screenshot collection

This folder contains six selected screenshots that were opened and checked against their actual contents. Several images with mismatched names and an unrelated billing screenshot were removed during the audit.

## Monitoring
- `cloudwatch-alarm-state.webp` — CloudWatch deletion alarm in ALARM state.
- `deletion-alert-email.webp` — actual SNS email alert for the deletion alarm.

## Backup and recovery
- `s3-backup-recovery-points.webp` — five completed recovery points in the Default vault.
- `backup-restore-verification.webp` — protected S3 resource and last backup timestamp.
- `backup-job-evidence.webp` — restored S3 bucket object inventory showing six objects.

## Terraform
- `terraform-no-change-plan.png` — successful no-change plan from the original operational Terraform workspace.

## Removed during audit

The previous file names did not consistently match their image contents. An unrelated AWS billing screenshot was also present. These were removed so the public evidence folder does not make false claims or expose unnecessary billing/account information.

## Publication safety

The Terraform plan screenshot includes a project bucket identifier and local Windows path. Inspect it before broad public sharing and redact those details if desired. Never publish access keys, secret keys, session tokens, MFA codes, MFA seeds or recovery codes.

See [the evidence tracker](../../EVIDENCE.md) for the full verification record.
