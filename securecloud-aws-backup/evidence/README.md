# SecureCloud evidence library

This folder is the evidence index for the AWS implementation. It separates screenshot-backed console observations from test results recorded during the project.

## Evidence register

| ID | Evidence item | What it demonstrates | Recorded date | Publication status |
|---|---|---|---|---|
| SC-01 | S3 bucket overview and versioning | Main bucket exists in ap-south-2; versioning enabled | 8 Dec 2026 | Screenshot retained in conversation; public image pending |
| SC-02 | S3 default encryption | SSE-S3 (AES256) and Bucket Key setting shown | 20 Dec 2026 review | Screenshot retained in conversation; public image pending |
| SC-03 | S3 Block Public Access | Block all public access enabled | 20 Dec 2026 review | Screenshot retained in conversation; public image pending |
| SC-04 | S3 Object Ownership | BucketOwnerEnforced; ACLs disabled | 20 Dec 2026 review | Screenshot retained in conversation; public image pending |
| SC-05 | AWS Backup vault | Default vault and five recovery points shown as completed | 20 Dec 2026 review | Screenshot retained in conversation; public image pending |
| SC-06 | AWS Backup plan | Daily backup rule, schedule and seven-day retention | 20 Dec 2026 review | Screenshot retained in conversation; public image pending |
| SC-07 | Backup job history | Three successful jobs and one earlier AccessDenied failure | 20 Dec 2026 review | Screenshot retained in conversation; public image pending |
| SC-08 | Restore job | Restore completed to `securecloud-restore-test-20261218` | 18 Dec 2026 | Screenshot retained in conversation; public image pending |
| SC-09 | Terraform state | Five existing S3 resources tracked by original workspace | 20 Dec 2026 | Terminal evidence retained in conversation; public image pending |
| SC-10 | Terraform no-change plan | Terraform refreshed five resources and returned “No changes” | 20 Dec 2026 | Written verification published; screenshot image pending |
| SC-11 | Deletion alert and SNS email | Controlled S3 deletion triggered CloudWatch alarm and email | 16 Dec 2026 | Historical screenshot/email evidence retained in conversation; public image pending |
| SC-12 | IAM/MFA and AssumeRole | IAM user, role, MFA and successful STS role assumption | 9–20 Dec 2026 | Historical screenshot/terminal evidence retained in conversation; public image pending |

## Evidence handling

The screenshots supplied during the project include AWS console account context and identifiers. Before public image publication, redact:
- AWS account ID and personal account display name.
- Full bucket names and resource ARNs where not required.
- Recovery point IDs, resource IDs and canonical IDs.
- Personal email addresses, source IPs and request identifiers.
- Any access key, session token, MFA secret or other credential (never publish these).

Do not redact the service setting, status, date, region, resource type or test result needed to understand the evidence.

## Important distinction

“Screenshot retained in conversation; public image pending” means the screenshot was supplied in the ChatGPT conversation but has not been committed as a binary image in this GitHub repository. The written evidence records and test outcomes are documented separately. No screenshot publication is claimed until the actual image file is visible in this folder.

## Related records

- [Project README](../README.md)
- [Evidence and verification tracker](../EVIDENCE.md)
- [Terraform no-change plan verification](terraform-no-changes-plan-2026-12-20.md)
- [Architecture source](../architecture.mmd)
