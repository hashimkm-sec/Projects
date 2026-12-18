# Evidence and verification tracker

This file separates observed evidence from outstanding tests. Update it only when new console or CLI output confirms a result. Do not include raw credentials, session tokens, MFA codes, or unredacted account-specific logs.

## Verified from project screenshots / CLI output

| Area | Evidence observed | Status |
|---|---|---|
| IAM role | `SecureCloud-Backup-Role` exists; trust permits `securecloud-operator` to assume it | Configured |
| IAM user | Console access and MFA enabled; scoped AssumeRole policy attached | Configured |
| STS | `aws sts get-caller-identity` returned an assumed-role ARN for the expected role | Tested |
| S3 bucket | Existing bucket successfully imported into Terraform | Verified |
| S3 versioning | Terraform import and state inspection; enabled = true | Verified |
| S3 default encryption | Terraform state showed AES256 and Bucket Key enabled | Verified |
| Public access block | CLI returned all four public-access-block flags as true | Verified |
| Object ownership | CLI returned `BucketOwnerEnforced` | Verified |
| Terraform | `terraform fmt` and `terraform validate` succeeded | Verified |
| Terraform plan | Saved plan showed no changes against imported resources | Verified |
| CloudTrail | Trail and CloudWatch log integration configured; event records were previously inspected | Configured / event evidence observed |
| CloudWatch deletion filter | Filter pattern matches S3 `DeleteObject` events | Configured |
| CloudWatch alarm | Threshold and SNS alarm action configured | Configured |
| SNS email subscription | Subscription status shown as Confirmed | Verified |

## Observed absence / not configured

The CLI checks returned:
- No S3 lifecycle configuration.
- No S3 replication configuration.
- No S3 bucket-tag set.
- No bucket logging configuration was returned.
- S3 notification configuration showed only an empty EventBridge configuration.

These are not automatically failures; they are simply not claimed as configured project features.

## Outstanding tests

- [ ] Perform a controlled deletion test using a uniquely named disposable object.
- [ ] Confirm the matching `DeleteObject` CloudTrail data event.
- [ ] Confirm the CloudWatch metric increments.
- [ ] Confirm the alarm transitions into ALARM.
- [ ] Confirm the SNS email is actually delivered.
- [ ] Implement and test automated backup creation.
- [ ] Complete a version-based recovery drill and record the result.
- [ ] Review Terraform configuration for complete coverage of intended resources.
- [ ] Run final security and cost review.

## Sanitization checklist before publishing evidence

- [ ] Remove AWS account IDs where not needed.
- [ ] Redact access key IDs, secret keys, session tokens, and MFA details.
- [ ] Redact source IP addresses and personal email addresses.
- [ ] Redact request IDs, host IDs, console URLs, and other unnecessary identifiers.
- [ ] Never commit Terraform state, plan files, or raw credential exports.
