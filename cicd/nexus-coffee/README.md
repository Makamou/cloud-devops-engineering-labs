# Nexus Coffee - DevOps CI/CD Engineering Lab

## Project Information

- ID: NIT-DEVOPS-001
- Baseline: NIT Academy Revision 7
- Edition: Enhanced DevOps
- Started: December 13, 2026
- Training: CDEM-001 v2.0
- Status: Technical implementation and validation complete; instructor review pending

## Objective

Implement, secure, test and document a reproducible
CI/CD pipeline for a Java web application.

## Technology Stack

| Technology | Version |
| --- | --- |
| Rocky Linux | 9.8 ARM64 |
| Java JDK | 21.0.13.1 LTS |
| Git | 2.52.1 |
| Jenkins | 2.580.3 LTS |
| Apache Maven | 3.6.3 |
| Apache Tomcat | 11.0.30 |

## Architecture

GitHub upstream -> Local enhanced Git repository -> Jenkins -> Maven and JUnit -> WAR -> Tomcat -> Smoke tests

The CI pipeline is operational.
Tomcat deployment is automated through the Jenkins pipeline.

## Progress

- [x] Linux environment preparation
- [x] Documentation workspace
- [x] Java and Jenkins installation
- [x] Jenkins configuration
- [x] GitHub source integration
- [x] Maven integration
- [x] VM backup and recovery validation
- [x] Tomcat installation and configuration
- [x] Manual WAR deployment
- [x] Frontend and backend validation
- [x] Jenkins CI pipeline
- [x] Artifact checksum verification
- [x] Version-controlled enhanced Jenkinsfile
- [x] Automated unit tests
- [x] Automated Tomcat deployment
- [x] Automated smoke tests
- [x] Deployment rollback validation
- [ ] Final documentation and publication review
- [ ] Instructor review

## Verified Results

- Jenkins freestyle build: SUCCESS
- Maven application build: SUCCESS
- Jenkins pipeline build #9: SUCCESS
- JUnit 5 quality gate: 12 tests passed
- Intentional unit-test failure: deployment blocked
- Intentional post-deployment failure: automated rollback verified
- WAR artifact archiving: PASS
- Archived artifact checksum: PASS
- Application HTTP response: 200
- Backend order submission: HTTP 200
- SELinux: Enforcing
- Firewalld: Active

## Troubleshooting

The first pipeline failed because Maven used Java 17
while the application required Java 21.

The issue was resolved by explicitly configuring
JAVA_HOME and PATH in the Jenkins pipeline.

## Security

- Jenkins and Tomcat restricted to loopback access.
- Remote browser access through SSH tunnels.
- Dedicated non-root service accounts.
- Raw implementation evidence retained privately.
- No cloud infrastructure costs.

## Limitations

- Builds and deployments require manual triggering.
- The enhanced application source is stored in a local Git repository; it is not published in this portfolio.
- The rollback experiment uses an intentional post-deployment failure and a fixed, protected recovery artifact.
- Recovery from VM loss, Jenkins interruption and all Tomcat failures has not been demonstrated.
- This is a local engineering lab, not a production system.

## Attribution

Application baseline provided by NIT Academy:

https://github.com/nitacademy/nexus-coffee

This lab documents independent implementation,
troubleshooting and DevOps engineering enhancements.

## Engineering Report

[Final CI/CD Engineering Report](docs/09-final-engineering-report.md)

## Verified Evidence

The following screenshots document the local Jenkins/Maven/Tomcat implementation. Intentional failure demonstrations are identified separately from the final successful pipeline.

![Final successful CI/CD pipeline](evidence/screenshots/17-final-cicd-pipeline.png)

| Evidence | Screenshot |
|---|---|
| Earlier CI/CD pipeline execution | [Pipeline](evidence/screenshots/08-cicd-pipeline.png) |
| Archived WAR artifact | [Artifact](evidence/screenshots/09-archived-artifact.png) |
| 12 passing JUnit tests | [Test results](evidence/screenshots/10-junit-test-results.png) |
| Intentional quality gate failure | [Quality gate](evidence/screenshots/11-quality-gate-failure.png) |
| Successful application order | [Application](evidence/screenshots/13-successful-order.png) |
| Smoke tests and security verification | [Validation](evidence/screenshots/14-15-smoke-tests-security-validation.png) |
| Intentional failure and recovery | [Rollback](evidence/screenshots/16-automated-rollback.png) |

The final successful deployment is Jenkins pipeline build #9. Rollback and quality-gate failure screenshots document controlled tests, not unresolved production failures.
