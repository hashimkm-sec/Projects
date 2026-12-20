<div align="center">

# My Technical Projects

### AWS Cloud · Linux · IT Infrastructure · Security

*A hands-on technical portfolio focused on practical cloud, infrastructure and security work.*

[![AWS](https://img.shields.io/badge/AWS-Cloud%20Security-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)](./securecloud-aws-backup/)
[![Linux](https://img.shields.io/badge/Linux-Administration-FCC624?style=for-the-badge&logo=linux&logoColor=111111)](./)
[![Azure](https://img.shields.io/badge/Azure-Identity%20%26%20RBAC-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](./IAM-Labs/)

</div>

---

## Explore the portfolio

| Project | Overview | Focus |
|:--|:--|:--|
| **[SecureCloud — AWS S3 Backup & Security Monitoring](./securecloud-aws-backup/)** | Secure S3 storage, IAM role assumption, CloudTrail auditing, CloudWatch deletion detection, SNS email alerts, AWS Backup recovery and Terraform | AWS · Cloud Security · IAM · Monitoring · Backup · Terraform |
| **[AuthWatch](./authwatch/)** | Bash utility for summarizing SSH authentication events | Linux logs · Bash · SOC L1 fundamentals |
| **[Automated Directory Backup](./automated-directory-backup/)** | Timestamped archive of recently modified files | Bash · tar · Scheduling concepts |
| **[Identity & RBAC Lab](./IAM-Labs/)** | Azure role-assignment and resource-permission lab | Azure · IAM · RBAC |

---

## Featured project: SecureCloud

A practical AWS security project built in the Asia Pacific (Hyderabad) region. It combines S3 security controls, IAM role-based access, CloudTrail data-event auditing, CloudWatch alerting, SNS email delivery, AWS Backup and a tested restore workflow.

**Implementation highlights**
- S3 versioning, SSE-S3 default encryption, Block Public Access and BucketOwnerEnforced ownership.
- MFA-protected operator identity and an assumable project role.
- CloudTrail S3 object-level data events routed to CloudWatch Logs.
- CloudWatch metric filter and alarm for object-deletion events, with SNS email notification.
- Daily AWS Backup plan and a successful restore test.
- Five existing S3 resources imported into the original Terraform state; a later plan reported no changes.

**Evidence:** 12 selected screenshots, an evidence ledger, architecture source, Terraform source and written verification records are available in the [SecureCloud project](./securecloud-aws-backup/).

[Explore SecureCloud →](./securecloud-aws-backup/)

---

## AuthWatch — SSH Log Triage

Reads a sample or Linux authentication log and summarizes failed SSH passwords, invalid-user attempts and accepted logins. A configurable threshold highlights IP addresses with repeated failed attempts.

**Includes:** Bash script · synthetic log fixture · test script · setup guide.

[Explore AuthWatch →](./authwatch/)

> A learning and triage aid—not a production SIEM or proof of compromise.

## Automated Directory Backup

A course project that creates a timestamped compressed archive of files modified in the previous 24 hours. The project notes also explain how the script could be scheduled with cron.

**Practices:** Bash arguments · file timestamps · tar/gzip · scheduling concepts.

[Explore the backup project →](./automated-directory-backup/)

> An instructional project, not a production backup solution.

## Identity & RBAC Lab

A hands-on lab exploring how Azure role assignments affect a user's ability to work with cloud resources.

**Practices:** Identity and access management · role permissions · least-privilege concepts.

[Explore the IAM lab →](./IAM-Labs/)

---

## Learning approach

Projects document practical learning through implementation, validation, troubleshooting and evidence. Some began as guided course exercises; the portfolio distinguishes those learning exercises from independently verified project outcomes.
