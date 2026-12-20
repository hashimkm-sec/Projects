# Screenshot review history and publication decision

## Purpose

This note preserves the earlier chronological review of the project screenshot archive and explains how the final public gallery was selected. It is a historical review record; the current image-to-claim mapping is maintained in [SCREENSHOT_EVIDENCE_LEDGER.csv](SCREENSHOT_EVIDENCE_LEDGER.csv).

## Initial review limitation

The first reconstruction pass used dated contact sheets to map the project timeline. Contact-sheet thumbnails were useful for identifying likely evidence, but were not suitable for dependable reading, redaction or recruiter-facing publication. They were not promoted as standalone screenshots.

The later publication pass used the individual full-resolution source images for the selected gallery. Twelve images were individually selected, reviewed, redacted where required and uploaded under descriptive filenames.

## Chronological review

| Date / source group | Subjects reviewed | Publication decision |
|---|---|---|
| 12 Dec | S3 object listings and uploads; CloudTrail event history and log delivery; CloudWatch Logs/Insights; metric-filter creation; alarm configuration; SNS topic/subscription and confirmation | Historical candidates. No dedicated images from this group are in the final gallery. |
| 15 Dec | CloudTrail trail and data-event settings; IAM role, policies and trust relationship; CloudWatch alarm and log group; metric-filter configuration | Configuration work retained in the project verification tracker; no dedicated images from this group are in the final gallery. |
| 16 Dec | Alarm/metric configuration; controlled object deletion; CloudTrail event history; CloudWatch alarm state/metric; Gmail alert messages | Final gallery includes the alarm state, confirmed SNS subscription and received alarm email. |
| 17 Dec | AWS Backup jobs, initial AccessDenied failure, backup plan/rule, resource assignment, successful job details and recovery-point/vault screens | Final gallery includes the daily rule configuration. The written project record retains the initial failure and subsequent successful jobs. |
| 18 Dec | Restore workflow, completed restore job, restored S3 objects and downloaded test file; backup plan and recovery points; Terraform setup, imports and plan output | Final gallery includes completed restore, six-object destination, test-file content check, and S3 security settings. |
| 20 Dec | Backup vault/recovery points, Terraform state list, credential/MFA troubleshooting and successful no-change plan | Final gallery includes the successful no-change plan; transient credential errors were excluded. |

## Final published gallery

The gallery contains 12 selected images:

1. S3 versioning enabled.
2. S3 default encryption — SSE-S3.
3. S3 Block Public Access.
4. S3 object ownership — BucketOwnerEnforced.
5. AWS Backup daily rule configuration.
6. SNS email subscription confirmed.
7. CloudWatch S3 deletion alarm in ALARM state.
8. SNS/CloudWatch alarm email received.
9. AWS Backup restore job completed.
10. Restore destination showing six objects.
11. Restored test-file content checked.
12. Terraform plan reporting no changes.

See [screenshots/](screenshots/) and the [screenshot evidence ledger](SCREENSHOT_EVIDENCE_LEDGER.csv) for filenames, original source filenames, content descriptions, supported claims and redaction notes.

## Publication exclusions and claim boundaries

- Contact sheets and montage images are not published as original screenshots.
- Screenshots with credentials, access keys, session tokens, passwords, MFA secrets or unnecessary personal/account identifiers must not be published.
- Failed credential/role-assumption attempts are not represented as successful tests.
- The initial AWS Backup AccessDenied job is described as an initial failure followed by successful jobs, not as the final backup outcome.
- The gallery does not include dedicated screenshots for IAM policies, STS role assumption, CloudTrail setup or metric-filter creation. Those items are covered by the written verification tracker.
- The Block Public Access screenshot shows the overall “Block all public access” control, not each individual toggle.
- The Terraform screenshot supports a plan-only no-change result; it does not imply that an apply was run.
- The restore evidence supports completion, a six-object listing and a checked test-file content. It does not claim that every restored object's contents were individually opened.

## Current conclusion

The curated 12-image gallery is now published. The [project README](../README.md), [verification tracker](../EVIDENCE.md), [evidence index](README.md) and screenshot ledger are the current portfolio references. The historical review above should not be used to describe the gallery as empty or pending.
