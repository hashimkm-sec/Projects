# SecureCloud screenshot evidence

Twelve selected screenshots document the key outcomes of the SecureCloud project. The filenames are numbered in a logical review order and mapped to their original source records in the [evidence ledger](../SCREENSHOT_EVIDENCE_LEDGER.csv).

| # | Screenshot | What it supports |
|---:|---|---|
| 01 | [S3 versioning enabled](01-s3-versioning-enabled.png) | Versioning status shown as Enabled. |
| 02 | [S3 default encryption — SSE-S3](02-s3-default-encryption-sse-s3.png) | SSE-S3 default encryption and Bucket Key enabled. |
| 03 | [S3 Block Public Access](03-s3-block-public-access-enabled.png) | “Block all public access” shown as On. |
| 04 | [S3 object ownership](04-s3-object-ownership-bucket-owner-enforced.png) | BucketOwnerEnforced ownership and ACLs disabled. |
| 05 | [AWS Backup daily rule](05-aws-backup-daily-rule-configuration.png) | Daily schedule, start/completion windows, retention and vault. |
| 06 | [SNS subscription confirmed](06-sns-email-subscription-confirmed.png) | Email subscription status shown as Confirmed. |
| 07 | [CloudWatch deletion alarm](07-cloudwatch-s3-deletion-alarm-in-alarm-state.png) | Alarm shown in ALARM state with deletion metric reaching threshold. |
| 08 | [SNS alarm email received](08-sns-cloudwatch-alarm-email-received.png) | Actual AWS alarm notification and state transition received by email. |
| 09 | [AWS Backup restore completed](09-aws-backup-restore-job-completed.png) | Restore job completed; console reported four minutes. |
| 10 | [Restore destination — six objects](10-s3-restore-destination-six-objects.png) | Six objects visible in the restore destination. |
| 11 | [Restored test-file content](11-restored-backup-test-file-content-verified.png) | Downloaded test file opened and contents checked. |
| 12 | [Terraform no-change plan](12-terraform-plan-no-changes.png) | Five resources refreshed and Terraform reported no changes. |

## Reading the evidence correctly

- Screenshots show the state visible at capture time; they are not a guarantee of current live AWS configuration.
- Screenshot 03 shows the overall “Block all public access” control, not each individual toggle.
- Screenshot 08 supports email receipt; screenshot 07 supports the CloudWatch alarm state. Together they document the alert test.
- Screenshots 09–11 document restore completion, the six-object destination listing and a checked test-file content. They do not claim every restored object's contents were individually inspected.
- Screenshot 12 documents a plan-only result. No Terraform apply was run as part of that verification.
- The gallery does not include dedicated screenshots of IAM policies, STS role assumption, CloudTrail setup or metric-filter creation. See [EVIDENCE.md](../../EVIDENCE.md) for the wider verification record.

Use the [evidence ledger](../SCREENSHOT_EVIDENCE_LEDGER.csv) for original filenames, context and redaction notes.
