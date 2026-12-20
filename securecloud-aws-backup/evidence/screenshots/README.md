# SecureCloud screenshot collection

The 15 selected screenshot files in this folder provide visual evidence for the SecureCloud AWS project. The project README includes a visual gallery; the full evidence tracker explains the configuration and test outcome represented by each image.

## Screenshot files

### S3 security
- `s3-versioning-properties.webp`
- `s3-encryption-properties.webp`
- `s3-backup-recovery-points.webp`

### IAM
- `iam-user-and-access-setup.png`
- `iam-policy-configuration.png`
- `iam-role-policy-review.png`

### Audit and monitoring
- `sns-subscription-evidence.png`
- `cloudwatch-alarm-state.webp`
- `deletion-alert-email.webp`

### Backup and recovery
- `backup-job-evidence.webp`
- `restore-job-completed.webp`
- `backup-restore-verification.webp`

### Terraform
- `terraform-no-change-plan.png`
- `terraform-state-and-validation.webp`

## Evidence status

- Deletion alert and SNS email delivery: successfully tested on 16 December 2026.
- AWS Backup restore: successfully tested on 18 December 2026; six objects restored and a file's contents checked.
- Terraform: five existing S3 resources tracked in the original operational state; a no-change plan was recorded on 20 December 2026.

## Publication safety

The screenshots are committed to the repository. Before sharing this repository broadly, inspect each image at full resolution and redact any unnecessary personal or account identifiers, including account IDs, account display names, personal email addresses, source IPs, request IDs and full resource identifiers.

**Never publish** AWS access keys, secret keys, session tokens, MFA codes, MFA seeds or recovery codes. If any credential appears in an image, remove that image from public history and rotate the exposed credential as appropriate.

Do not obscure the technical status, relevant service setting or test result needed to validate the project.

See [the evidence tracker](../../EVIDENCE.md) for the full verification record.
