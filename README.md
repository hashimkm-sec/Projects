<div align="center">

# 🚀 My Technical Projects

### AWS Cloud · Linux · IT Infrastructure · Security

*A hands-on learning portfolio — built one project at a time.*

[![Bash](https://img.shields.io/badge/Bash-Scripting-293137?style=for-the-badge&logo=gnubash&logoColor=white)](./)
[![Linux](https://img.shields.io/badge/Linux-Administration-FCC624?style=for-the-badge&logo=linux&logoColor=111111)](./)
[![Azure](https://img.shields.io/badge/Azure-Identity%20%26%20RBAC-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](./)

</div>

---

## 🧭 Explore the portfolio

| Project | What you’ll find | Focus |
|:--|:--|:--|
| ☁️ **[SecureCloud – AWS S3 Backup & Security Monitoring](./securecloud-aws-backup/)** | Secure S3 storage, IAM role-based access, CloudTrail auditing, CloudWatch deletion alerts, SNS email notifications, AWS Backup recovery and Terraform | AWS · Cloud Security · IAM · Monitoring · Backup · Terraform |
| 🛡️ **[AuthWatch](./authwatch/)** | A Bash tool for summarizing SSH authentication log events | Linux logs · Bash · SOC L1 fundamentals |
| 📦 **[Automated Directory Backup](./automated-directory-backup/)** | A course project that archives recently modified files | Bash · `tar` · Scheduling concepts |
| 🔐 **[Identity & RBAC Lab](./IAM-Labs/)** | An Azure lab exploring roles and resource permissions | Azure · IAM · RBAC |

---

## ☁️ SecureCloud – AWS S3 Backup & Security Monitoring
### Secure Storage · Audit Visibility · Recovery · Infrastructure as Code

A practical AWS security project built in the Hyderabad region. It secures an S3 bucket with versioning, encryption and public-access blocking; uses IAM role assumption and MFA; audits S3 object activity with CloudTrail; detects deletion events with CloudWatch; sends SNS email alerts; and verifies backup recovery with AWS Backup.

**Includes:** Architecture source · evidence and verification tracker · reusable Terraform S3 configuration · documented deletion-alert and restore tests.

[**Explore SecureCloud →**](./securecloud-aws-backup/)

> The project documents observed limitations and an earlier failed backup job alongside successful later backups and recovery. Screenshot binaries are being curated and redacted before publication.

---

## 🛡️ AuthWatch
### SSH Log Triage

Reads a sample or Linux authentication log and summarizes failed SSH passwords, invalid-user attempts, and accepted logins. A configurable threshold highlights IP addresses with repeated failed attempts.

**Includes:** Bash script · synthetic log fixture · test script · setup guide

[**Explore AuthWatch →**](./authwatch/)

> A learning and triage aid—not a production SIEM or proof of compromise.

---

## 📦 Automated Directory Backup
### Bash Course Project

Creates a timestamped compressed archive of files modified in the previous 24 hours. The project notes also explain how the script could be scheduled with cron.

**Practices:** Bash arguments · file timestamps · `tar` and gzip · scheduling concepts

[**Explore the backup project →**](./automated-directory-backup/)

> An instructional project, not a production backup solution.

---

## 🔐 Identity & RBAC Lab
### Azure Access Control

A hands-on lab exploring how Azure role assignments affect a user’s ability to work with cloud resources.

**Practices:** Identity and access management · role permissions · least-privilege concepts

[**Explore the IAM lab →**](./IAM-Labs/)

---

## 🌱 The learning journey

These projects document practical learning in Linux, IT infrastructure, and security. Some began as guided course exercises. I’m continuing to understand each step, improve my work, and build on these foundations.

<div align="center">

**Thanks for stopping by ✨**

</div>
