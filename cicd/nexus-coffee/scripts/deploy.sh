#!/bin/bash
# Historical Build 3 script. Superseded by Jenkins automated deployment.
set -euo pipefail

BASE=/opt/nexus-coffee-deploy
WEBAPPS=/opt/tomcat/webapps
RELEASE="$BASE/releases/build-3.war"
CURRENT="$WEBAPPS/nexus-coffee.war"
BACKUP="$BASE/backups/previous.war"

EXPECTED="2f859c0260502292594235e0ede86f0bc65100c60f1ce3640726c3148e8f1063"

exec 9>"$BASE/deploy.lock"
flock -n 9 || exit 1

echo "=== VERIFY RELEASE ==="
echo "$EXPECTED  $RELEASE" | sha256sum -c -

echo "=== BACKUP CURRENT RELEASE ==="
install -o root -g root -m 0600 "$CURRENT" "$BACKUP"

deploy() {
    systemctl stop tomcat || return 1
    rm -rf -- "$WEBAPPS/nexus-coffee" || return 1
    install -o root -g tomcat -m 0640 "$1" "$CURRENT" || return 1
    systemctl start tomcat || return 1
}

validate() {
    for attempt in $(seq 1 15); do
        if "$BASE/smoke-test.sh"; then
            return 0
        fi
        sleep 2
    done
    return 1
}

echo "=== DEPLOY BUILD 3 ==="

if deploy "$RELEASE" && validate; then
    echo "=== DEPLOYMENT SUCCESSFUL ==="
    sha256sum "$CURRENT"
    exit 0
fi

echo "=== DEPLOYMENT FAILED: ROLLING BACK ==="

if deploy "$BACKUP" && validate; then
    echo "=== ROLLBACK SUCCESSFUL ==="
    exit 1
fi

echo "=== CRITICAL: ROLLBACK FAILED ==="
exit 2
