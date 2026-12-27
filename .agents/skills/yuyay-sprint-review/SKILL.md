---
name: yuyay-sprint-review
description: >-
  Use this skill when checking Sprint progress, reviewing a teammate's pull
  request, verifying Definition of Done (DoD), or managing GitHub issues and
  assignments in Yuyay using the gh CLI.
---

# Revisión de PRs, DoD y seguimiento de Sprint — Yuyay

Procedimiento para revisar Pull Requests, validar la Definición de «Hecho» (sección 5.7 de `Yuyay_Informe.pdf`) y gestionar tareas en GitHub.

## 1. Consultar estado del Sprint e issues

```bash
# Ver mis tareas abiertas
gh issue list --assignee @me --state open

# Ver todas las tareas de un sprint
gh issue list --milestone "Sprint 1 · Base técnica" --state all --json number,title,state,assignees

# Ver Pull Requests abiertos
gh pr list --state open
```

## 2. Revisar un Pull Request de otro integrante

1. Inspeccionar metadatos, checks de CI y diff:
   ```bash
   gh pr view <PR_NUMBER>
   gh pr checks <PR_NUMBER>
   gh pr diff <PR_NUMBER>
   ```
2. Verificar la **Definición de «Hecho» (DoD)** de Yuyay:
   - [ ] El PR apunta a `develop` (no directamente a `main`).
   - [ ] Enlaza la issue/historia (`Closes #XX`) y describe criterios de aceptación.
   - [ ] Cumple los criterios de aceptación indicados en la issue.
   - [ ] Respeta la separación MVVM (`presentation` / `domain` / `data`) y no invade features ajenos sin justificación.
   - [ ] Incluye pruebas unitarias o de widget asociadas (cuando corresponde).
   - [ ] `flutter analyze`, `flutter test` y CI de GitHub Actions pasan sin errores.
   - [ ] No incluye credenciales, `google-services.json`, claves privadas ni datos personales reales.
   - [ ] Cumple accesibilidad (controles ≥ 48 dp, texto escalable hasta 1.5, contraste AA, `Semantics`).
   - [ ] Actualiza documentación afectada si cambia comportamiento, rutas o dependencias.
3. Registrar la revisión:
   ```bash
   # Aprobar
   gh pr review <PR_NUMBER> --approve --body "Revisado contra DoD y criterios de aceptación. Todo en orden."

   # Solicitar cambios
   gh pr review <PR_NUMBER> --request-changes --body "Observaciones: ..."
   ```

## 3. Reglas para cerrar una issue

- Una issue solo se cierra cuando su PR revisado se integra en `develop` (o cuando la validación técnica queda evidenciada con comentario/captura en la issue).
- Para comprobar si un colaborador puede ser asignado a una issue, revisa si ya aceptó la invitación:
  ```bash
  gh api repos/RonaldoTcnJnc/Yuyay/collaborators --jq '.[].login'
  gh api repos/RonaldoTcnJnc/Yuyay/invitations --jq '.[] | "\(.invitee.login) (pending)"'
  ```
