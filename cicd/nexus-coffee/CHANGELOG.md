# Implementation History

## 2026-12-13 - Milestone 001

### Completed
- Verified Rocky Linux 9.8 ARM64.
- Upgraded VM memory to 8 GB.
- Verified CPU, storage and connectivity.
- Preserved RHCSA LVM configuration.
- Verified SELinux and Firewalld.
- Created documentation workspace.
- Captured environment evidence.
- Restricted evidence permissions.

### Engineering Decisions
- Use local infrastructure at no cloud cost.
- Follow NIT Academy Revision 7.
- Implement professional CI/CD enhancements.
- Document and verify every stage.

### Outstanding
- Confirm VM backup.
- Install Java 21 JDK and Jenkins.

## 2026-12-13 - Milestone 002

### Completed
- Installed Java 21 JDK.
- Installed Jenkins LTS 2.580.3.
- Verified dedicated Jenkins service account.
- Configured Jenkins on port 8085.
- Restricted Jenkins to loopback access.
- Enabled automatic service startup.
- Verified HTTP 200 response.
- Preserved SELinux and firewall protection.

### Evidence
- evidence/terminal-outputs/02-java-installation.txt
- evidence/terminal-outputs/03-jenkins-installation.txt
- evidence/terminal-outputs/04-jenkins-validation.txt

### Next
- Secure Jenkins web console access.
- Configure administrator and plugins.
- Execute first freestyle job.

## 2026-12-13 - Milestone 003

### Completed
- Configured Jenkins web console.
- Established secure SSH tunnel access.
- Created dedicated administrator account.
- Completed first freestyle build.
- Verified non-root Linux execution.
- Verified Java runtime and compiler.

### Build Result
Build #1: SUCCESS

### Next
Git and GitHub integration.

## 2026-12-13 - Milestone 004: Source Control and Build Automation

- Installed Git and Maven.
- Connected Jenkins to the NIT Academy source repository.
- Verified checkout of the application source.
- Resolved Java 17 versus Java 21 Maven configuration.
- Built and archived the Nexus Coffee WAR.

## 2026-12-13 - Milestone 005: Application Deployment

- Created a VM clone and validated boot, LVM and application artifacts.
- Installed Apache Tomcat 11.0.30 as a dedicated non-root service.
- Restricted Tomcat to loopback access.
- Deployed the WAR manually and verified frontend and backend functionality.
- Confirmed SELinux and firewall protections remained enabled.

## 2026-12-13 - Milestone 006: Jenkins CI/CD

- Implemented a Jenkins pipeline for Java 21 and Maven.
- Archived and fingerprinted WAR artifacts.
- Configured restricted Tomcat Manager deployment credentials.
- Automated application deployment and three HTTP smoke tests.
- Verified successful deployment through Jenkins Build #4.

## 2026-12-13 - Milestone 007: Quality Gates

- Added 12 JUnit 5 tests to a local enhancement branch.
- Configured Jenkins to record JUnit test results.
- Demonstrated that an intentional test failure stops later pipeline stages.
- Confirmed the original tests pass after removing the injected failure.
- Integrated the quality gate into the main CI/CD pipeline.

## 2026-12-13 - Milestone 008: Automated Rollback

- Preserved a verified, protected known-good WAR.
- Added recovery-artifact checksum verification to Jenkins.
- Demonstrated successful normal deployment in Build #6.
- Demonstrated quality-gate enforcement in Build #7.
- Triggered an intentional post-deployment failure in Build #8.
- Verified automatic redeployment of the known-good WAR.
- Independently confirmed that the restored WAR differed from Build #8.
- Verified all three smoke tests after rollback.

## 2026-12-13 - Milestone 009: Final Technical Validation

- Executed final normal deployment, Jenkins Build #9: SUCCESS.
- Verified 12 passing unit tests.
- Verified archived and deployed WAR SHA-256 checksums match:
  7734781842ddbb9e9dc32c69920510f00634005959200019b1ec8a92529970cf
- Verified Jenkins and Tomcat services remain active.
- Verified SELinux Enforcing and Firewalld running.
- Verified both web services bind only to loopback interfaces.
- Verified Jenkins cannot execute sudo.
- Confirmed all three application smoke tests pass.

## Remaining Before Project Closure

- Finish documentation and attribution review.
- Sanitize all material selected for public publication.
- Publish the approved documentation through a GitHub pull request.
- Prepare the private instructor evidence package and obtain instructor review.
