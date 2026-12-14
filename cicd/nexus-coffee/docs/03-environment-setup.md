# Environment Setup

## Project
NIT-DEVOPS-001 — Nexus Coffee

## Verification Date
December 13, 2026

## Objective
Prepare and validate a local Linux environment
for the Nexus Coffee CI/CD implementation.

## Infrastructure
- Host: Apple Silicon Mac
- Hypervisor: UTM/QEMU
- OS: Rocky Linux 9.8
- Architecture: aarch64
- Hostname: rocky-rhcsa
- CPU: 4 cores
- Allocated RAM: 8 GB
- Usable RAM: 7.4 GiB
- Available RAM: 7.0 GiB
- Swap: 3.9 GiB
- Available root storage: 38 GB
- Available home storage: 19 GB

## Security
- SELinux: Enforcing
- Firewalld: Running
- Jenkins and Tomcat ports available
- No cloud infrastructure required

## Engineering Improvements
- Increased VM memory from 4 GB to 8 GB.
- Created an isolated project workspace.
- Preserved existing RHCSA LVM configuration.
- Established evidence-based documentation.

## Verification Commands
hostnamectl
cat /etc/os-release
uname -m
nproc
free -h
df -h
ip -br a
getenforce
findmnt /mnt/lvm-training

## Evidence
evidence/terminal-outputs/01-environment.txt

## Result
Technical environment validation: PASS

## Outstanding
VM clone created and recovery validation passed.
