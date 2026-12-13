# Runbook de Release, Rollback y Registro de Evidencia

## 1. Propósito y Alcance
Este procedimiento define cómo liberar versiones del sistema de citas odontológicas mediante artefactos inmutables, cómo ejecutar un rollback controlado ante incidentes y cómo registrar evidencia verificable en `evidence/`.

## 2. Principios de Promoción Inmutable
- **Origen único (`main`):** Todo release parte de un commit verificado en `main` con el workflow de CI en verde.
- **Identidad inmutable:** Cada versión se identifica con SemVer (`vX.Y.Z`) vinculada al commit SHA y al digest `sha256` del artefacto construido. Nunca se sobrescribe una etiqueta o artefacto ya publicado.
- **Validación previa:** Antes de promover a un entorno, se ejecuta `ops/scripts/validate-env.sh` contra el contrato de entorno correspondiente sin valores de ejemplo ni secretos expuestos.

## 3. Procedimiento de Release (Promoción)
1. Verificar que `main` esté actualizada y que el commit objetivo haya superado CI (`validate-env.sh` y `pytest`).
2. Validar el contrato de entorno del destino antes de desplegar:
   ```bash
   bash ops/scripts/validate-env.sh <ruta_contrato_entorno>