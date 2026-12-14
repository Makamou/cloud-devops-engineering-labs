# Nexus Coffee — CI/CD Engineering Report

**Project ID:** NIT-DEVOPS-001
**Training:** CDEM-001 v2.0
**Baseline:** NIT Academy Project 1, Revision 7
**Implementation date:** December 13, 2026
**Status:** Technical implementation complete; instructor review pending

## 1. Objective

Build, test, deploy and validate a Java web application using Jenkins, Maven and Apache Tomcat. Extend the academy exercise with automated unit testing, a deployment quality gate, artifact integrity checks, smoke testing and controlled automated rollback.

## 2. Architecture

The academy's Nexus Coffee application was retrieved from its upstream GitHub repository. An enhanced copy containing additional JUnit tests was maintained in a local Git repository.

The final delivery process is:

1. Jenkins checks out a pinned enhanced source commit.
2. Java 21 and Maven are validated.
3. Maven runs 12 JUnit 5 tests.
4. Jenkins stops the pipeline if tests fail.
5. Maven packages a WAR artifact.
6. Jenkins archives and fingerprints the WAR.
7. Jenkins verifies a protected known-good recovery artifact.
8. Jenkins deploys the WAR through the authenticated Tomcat Manager API and performs frontend and backend smoke tests.
9. If deployment validation fails, Jenkins attempts to redeploy the known-good artifact and validates the recovered application.

All services operate inside a Rocky Linux 9.8 ARM64 virtual machine. Jenkins and Tomcat listen on loopback interfaces and are accessed through SSH tunnels.

## 3. Technology

| Component | Verified version |
|---|---|
| Rocky Linux | 9.8 ARM64 |
| Java | OpenJDK 21.0.13.1 |
| Git | 2.52.1 |
| Jenkins | 2.580.3 LTS |
| Maven | 3.6.3 |
| Tomcat | 11.0.30 |
| Unit testing | JUnit Jupiter 5.11.4 |
| Test execution | Maven Surefire 3.5.2 |

## 4. Test and Deployment Results

| Jenkins build | Test scenario | Observed result |
|---|---|---|
| #6 | Normal deployment | SUCCESS |
| #7 | Intentional unit-test failure | FAILURE — deployment blocked |
| #8 | Intentional post-deployment failure | FAILURE — known-good WAR automatically restored |
| #9 | Final normal deployment | SUCCESS |

Final Build #9 recorded 12 passing unit tests with no failures, errors or skipped tests.

The three application smoke checks verified:

- Homepage content is served correctly.
- A two-quantity Latte order returns `totalCents: 900`.
- An invalid zero-quantity order returns HTTP 400.

The Build #9 archived WAR and the deployed WAR produced the same SHA-256 digest:

`7734781842ddbb9e9dc32c69920510f00634005959200019b1ec8a92529970cf`

## 5. Rollback Experiment

Jenkins Build #8 deployed a newly packaged WAR and passed its initial smoke checks. An intentional post-deployment failure then activated the rollback handler.

Jenkins verified the protected recovery artifact, redeployed it through Tomcat Manager and reran the smoke tests successfully.

Independent checksum verification confirmed that the restored application was the known-good Build #5 artifact rather than the failed Build #8 artifact.

Build #8 correctly ended with Jenkins status FAILURE while the application remained operational.

This validates the controlled rollback path. It does not establish recovery from every type of application, host, storage or infrastructure failure.

## 6. Security Controls

- SELinux remained Enforcing.
- Firewalld remained active.
- Jenkins port 8085 and Tomcat port 8080 were bound to loopback interfaces.
- Jenkins and Tomcat used separate non-root operating-system identities.
- Jenkins was not permitted to execute sudo.
- Tomcat deployment used an authenticated Manager API account through Jenkins credentials.
- The recovery artifact was readable but not writable by Jenkins.
- Private evidence was stored with restricted filesystem permissions.
- Public documentation excludes raw passwords, tokens, private keys and unsanitized logs.

The lab is not a production security reference architecture. Jenkins executes builds on its controller, and the deployment credential and local Tomcat Manager configuration require further hardening for production use.

## 7. Troubleshooting and Lessons

**Java mismatch:** Maven initially ran under Java 17 although the application required Java 21. Explicit `JAVA_HOME` and `PATH` settings resolved the problem.

**Git repository ownership:** Jenkins rejected the protected local Git repository as having dubious ownership. An explicit trusted-directory setting for the Jenkins operating-system account resolved the issue.

**Tomcat authentication:** Incorrect and duplicate user configuration caused Manager authentication failures. Restoring the known-good configuration and creating a single valid deployment account resolved the problem.

**Quality-gate verification:** A deliberately failing JUnit test demonstrated that packaging and deployment are skipped when the unit-test stage fails.

**Rollback verification:** Distinct archived and restored WAR checksums provided stronger proof of rollback than application availability alone.

## 8. Limitations and Academy Alignment

The academy's functional objectives were met: source checkout, Jenkins execution, Maven WAR packaging, Tomcat deployment and browser validation.

The implementation also includes enhancements beyond the baseline exercise. Procedural differences include using a local enhanced Git repository, pipeline-based authenticated deployment rather than the academy's specified deployment-plugin sequence, and a different Jenkins job naming arrangement.

Builds are manually triggered. The rollback artifact is fixed, not automatically selected from a release history. Full disaster recovery, unattended operations, zero-downtime deployment, and production-grade credential handling have not been demonstrated.

Instructor review and approval are still pending.

## 9. Evidence and Attribution

Private supporting evidence includes Jenkins build logs, unit-test reports, WAR checksums, smoke-test results, security verification output and application screenshots.

Source application credit: [NIT Academy Nexus Coffee](https://github.com/nitacademy/nexus-coffee).

The documentation and engineering enhancements are separate from the academy's original application source. Redistribution of the academy application is not part of this public portfolio submission.
