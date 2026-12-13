# Evidencia de Rollback Controlado — Retorno a v0.1.0

- **Fecha y hora:** 2026-12-13 16:55 (-04:00)
- **Responsable:** Daniel Quezada
- **Tipo de evento:** ROLLBACK (SIMULACION CONTROLADA)
- **Versiones involucradas:**
  - Etiqueta objetivo de retorno: `v0.1.0`
  - Commit SHA corto objetivo (`v0.1.0`): `<sha_corto_v0_1_0>`
  - Commit SHA corto revertido / origen: `<sha_corto_origen>`
  - Digest sha256 del artefacto objetivo: `sha256:<digest_o_pendiente>`
- **Motivo y alcance:** Simulacion de retorno controlado a la baseline `v0.1.0` manteniendo historial inmutable y trazabilidad en `evidence/releases/`.
- **Controles ejecutados:**
  - Verificacion de tag y commit objetivo (`git rev-parse --short v0.1.0`).
  - Ejecucion de reversion controlada (`git revert`) sin reescritura destructiva del historial.
  - Revision de estado del repositorio (`git status` y `git log`) y validacion en flujo CI mediante Pull Request.
- **Estado final y observaciones:** Simulacion de rollback completada y documentada conforme a `docs/runbook-release-rollback.md`.