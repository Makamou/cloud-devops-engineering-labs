# Jenkins CI Pipeline

## Project
NIT-DEVOPS-001 - Nexus Coffee

## Implementation Date
December 13, 2026

## Pipeline Stages

1. GitHub source checkout
2. Java and Maven validation
3. Maven compilation and packaging
4. WAR artifact verification
5. Artifact archiving and fingerprinting

## Troubleshooting

Build #1 failed because Maven used Java 17
while the application required Java 21.

Root cause:
Maven runtime and Java compiler version mismatch.

Resolution:
Explicitly configured JAVA_HOME and PATH.

Build #2 succeeded after the correction.

Build #3 succeeded after strengthening the
Java 21 version assertion.

## Verified Results

- Git checkout: PASS
- Java 21 assertion: PASS
- Maven compilation: PASS
- WAR generation: PASS
- Artifact archiving: PASS
- Pipeline build #3: SUCCESS

## Artifact SHA-256

2f859c0260502292594235e0ede86f0bc65100c60f1ce3640726c3148e8f1063

## Limitations

- No automated unit tests currently exist.
- Deployment was manual at this milestone; automated deployment was subsequently verified.
- Rollback was subsequently verified in Build #8.
- Raw build evidence is retained privately.

## Lessons Learned

- JAVA_HOME determines the Java runtime used by Maven.
- Successful compilation does not prove application correctness.
- Pipeline assertions help detect environment drift.
- Artifact checksums support integrity verification.
