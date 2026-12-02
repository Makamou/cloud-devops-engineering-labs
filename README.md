# Cloud & DevOps Engineering Labs

Hands-on documentation of Linux administration, cloud infrastructure, automation, reliability, and troubleshooting.

**Focus:** Linux · AWS · DevOps · Infrastructure automation

## Purpose

This repository is an engineering learning journal, built from practical exercises. Each lab aims to explain the objective, implementation, verification, troubleshooting, and lessons learned.

This work supports preparation for Cloud/DevOps and Linux administration roles. It does **not** represent a certification, production system, or completed expertise in every planned topic.

## Lab environment

- Rocky Linux 9.8 virtual machine, using QEMU/UTM
- Linux storage exercises using LVM and XFS
- Commands and validation documented with observed results where available

## Lab index

| Area | Lab | Status |
| --- | --- | --- |
| Linux storage | [LVM, volume expansion, and persistent mounts](linux/storage-and-lvm/README.md) | Documented from training; final filesystem growth verification pending |
| Linux memory | Swap management | Training in progress; write-up pending |
| Docker | Containers | Planned |
| Ansible | Configuration management | Planned |
| AWS / Terraform | Infrastructure as Code | Planned |
| CI/CD | Automated build and deployment | Planned |
| Kubernetes | Container orchestration | Planned |

*Planned topics are not claims of completed lab work.*

## Documentation standard

For each lab, record:

1. Objective, prerequisites, and architecture
2. Commands performed and why they were used
3. Actual validation and observable results
4. Failures, corrections, and remaining questions
5. Concise knowledge-retention notes and interview prompts

## Responsible sharing

Before publishing logs or screenshots, remove passwords, tokens, private keys, personal data, and sensitive infrastructure details. Document only outcomes that were actually verified.

## Next milestones

- Confirm the XFS filesystem size following the logical-volume expansion to 15 GiB.
- Complete and document the swap-management practical.
- Add sanitized evidence and diagrams as labs are verified.
