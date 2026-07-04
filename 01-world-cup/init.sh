#!/usr/bin/env bash
set -euo pipefail

if [[ -f "${INIT_MARKER}" ]]; then
  echo "World Cup dataset already initialized. Remove the neo4j_data volume to reload it."
  exit 0
fi

echo "Loading World Cup dataset into Neo4j..."
cypher-shell \
  -a "${NEO4J_URI}" \
  -u "${NEO4J_USERNAME}" \
  -p "${NEO4J_PASSWORD}" \
  -f /init/init.cypher

date -Iseconds > "${INIT_MARKER}"
echo "World Cup dataset loaded."
