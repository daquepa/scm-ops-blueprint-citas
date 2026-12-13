#!/usr/bin/env bash
set -euo pipefail

ENV_FILE="${1:-}"

if [[ -z "$ENV_FILE" || ! -f "$ENV_FILE" ]]; then
  echo "ERROR: Debe indicar la ruta a un archivo de entorno existente." >&2
  echo "Uso: bash ops/scripts/validate-env.sh <ruta-archivo-env>" >&2
  exit 1
fi

REQUIRED_VARS=(
  "APP_ENV"
  "APP_VERSION"
  "API_PORT"
  "LOG_LEVEL"
  "DB_HOST"
  "DB_PORT"
  "DB_NAME"
  "DB_USER"
  "DB_PASSWORD"
)

FORBIDDEN_VALUES=(
  "CHANGE_ME_IN_SECRET_STORE"
  "changeme"
  "password"
  "123456"
  "secret"
)

FAILED=0

for var in "${REQUIRED_VARS[@]}"; do
  line=$(grep -E "^${var}=" "$ENV_FILE" | head -n 1 || true)
  if [[ -z "$line" ]]; then
    echo "ERROR: Falta la variable requerida '${var}' en ${ENV_FILE}" >&2
    FAILED=1
    continue
  fi

  val="${line#*=}"
  val="${val%$'\r'}"
  val="${val#\"}"
  val="${val%\"}"

  if [[ -z "$val" ]]; then
    echo "ERROR: La variable '${var}' está vacía en ${ENV_FILE}" >&2
    FAILED=1
    continue
  fi

  lower_val=$(printf '%s' "$val" | tr '[:upper:]' '[:lower:]')
  for forbidden in "${FORBIDDEN_VALUES[@]}"; do
    lower_forbidden=$(printf '%s' "$forbidden" | tr '[:upper:]' '[:lower:]')
    if [[ "$lower_val" == "$lower_forbidden" ]]; then
      echo "ERROR: La variable '${var}' usa un valor placeholder o inseguro ('${val}') en ${ENV_FILE}" >&2
      FAILED=1
      break
    fi
  done
done

if [[ "$FAILED" -ne 0 ]]; then
  echo "RESULTADO: Validación de contrato de entorno FALLIDA para ${ENV_FILE}" >&2
  exit 1
fi

echo "RESULTADO: Contrato de entorno VÁLIDO para ${ENV_FILE}"