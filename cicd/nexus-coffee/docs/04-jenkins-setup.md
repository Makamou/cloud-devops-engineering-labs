# Jenkins Installation and Configuration

## Project
NIT-DEVOPS-001 - Nexus Coffee

## Date
December 13, 2026

## Configuration
- Jenkins version: 2.580.3 LTS
- Java version: 21.0.13.1 LTS
- Port: 8085
- Listen address: 127.0.0.1
- Access method: SSH tunnel
- Service account: jenkins
- Service management: systemd

## Engineering Improvements
- Restricted Jenkins network exposure.
- Preserved SELinux and firewalld.
- Selected plugins according to project needs.
- Created a dedicated administrator account.
- Enabled timestamped build logs.

## First Freestyle Job
- Name: nexus-coffee-environment-check
- Build number: 1
- Result: SUCCESS
- Execution user: jenkins
- Java runtime: PASS
- Java compiler: PASS
- Linux environment: PASS
- Resource validation: PASS

## Known Warning
ARM SVE unavailable in the virtual environment.
Java automatically disables SVE.
No build failure observed.

## Evidence
evidence/build-logs/05-first-freestyle-build.log

## Outstanding
- Verify complete installed plugin inventory.
- VM clone recovery validation completed.
