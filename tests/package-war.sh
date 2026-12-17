#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
"${MVN:-mvn}" -B -ntp clean verify

entries=$(jar tf target/nextwork-web-project.war)
grep -Fxq 'index.jsp' <<< "$entries"
grep -Fxq 'WEB-INF/web.xml' <<< "$entries"
echo 'WAR packaging smoke test passed.'
