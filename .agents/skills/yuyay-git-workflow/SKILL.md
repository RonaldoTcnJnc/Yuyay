---
name: yuyay-git-workflow
description: >-
  Use this skill when creating branches, writing commits, opening pull requests,
  syncing with develop/main, or configuring Git/GitHub CI workflow in the Yuyay
  repository. Enforces the branch model, conventional commits, PR template, and
  security rules required by Yuyay_Informe.pdf (sections 5.6 and 5.7).
---

# Flujo de trabajo Git y Pull Requests — Yuyay

Basado en las secciones **5.6 (Gestión del repositorio y evidencias de participación)** y **5.7 (Definiciones de Listo y Hecho)** de `Yuyay_Informe.pdf`.

## 1. Modelo de ramas

| Rama | Propósito | Regla |
|---|---|---|
| `main` | Versión entregada / hito | Prohibido hacer push directo. Solo recibe PRs desde `develop`. |
| `develop` | Integración continua del equipo | Recibe PRs revisados desde ramas `feature/*` o `fix/*`. |
| `feature/<ID>-<slug>` | Una rama por tarea o historia | Ejemplos: `feature/HU04-confirmar-toma`, `feature/S1-T02-navegacion-base`. |
| `fix/<ID>-<slug>` | Corrección puntual de un bug | Ejemplo: `fix/S1-T09-overflow-login`. |

> **Nunca** hagas `git push --force` en `main` ni `develop`.

## 2. Convención de commits

Cada integrante debe acumular **commits significativos** (meta del informe: **≥ 15 commits significativos** y al menos **1 PR propio**). No agrupes toda una tarea en un único commit gigante.

Usa el formato **Conventional Commits** en minúsculas y en español o inglés consistente (preferiblemente español, igual que el repositorio):

```text
<tipo>(<ámbito opcional>): <descripción corta en imperativo>
```

| Tipo | Cuándo usarlo | Ejemplo |
|---|---|---|
| `feat` | Nueva funcionalidad, pantalla o caso de uso | `feat(auth): agregar pantalla de inicio de sesión` |
| `fix` | Corrección de un error o problema visual | `fix(tomas): evitar overflow con escala de texto 1.5` |
| `test` | Pruebas unitarias, de widget o integración | `test(medicamentos): probar validación del formulario` |
| `docs` | Cambios en README, ADR, diagramas o guías | `docs(git): documentar flujo de ramas y PRs` |
| `refactor` | Mejora interna sin cambiar comportamiento | `refactor(routing): centralizar nombres de rutas` |
| `ci` | Workflows de GitHub Actions | `ci: agregar analyze y test en pull requests` |
| `chore` | Mantenimiento, config o dependencias | `chore(deps): actualizar flutter_lints` |

## 3. Procedimiento paso a paso por tarea

1. **Verificar la issue asignada** (número, alcance y criterios de aceptación):
   ```bash
   gh issue view <NUMERO>
   ```
2. **Sincronizar `develop` y crear la rama de la tarea**:
   ```bash
   git fetch origin
   git checkout develop
   git pull origin develop
   git checkout -b feature/<ID>-<descripcion-corta>
   ```
3. **Desarrollar en incrementos pequeños**:
   - Mantén los cambios dentro de las carpetas de tu feature/tarea para no chocar con otros colaboradores.
   - Haz commits separados por avance lógico (ej. estructura/modelo → UI → pruebas → docs).
4. **Verificar que no haya secretos ni datos reales antes de confirmar**:
   - Nunca agregues `google-services.json`, `*.jks`, `*.keystore`, tokens, cuentas de servicio ni datos personales reales.
   - Revisa `git status` y `git diff --staged`.
5. **Ejecutar validaciones locales obligatorias**:
   ```bash
   dart format --output=none --set-exit-if-changed lib test
   flutter analyze
   flutter test
   ```
   Corrige cualquier error o advertencia antes de subir la rama.
6. **Subir la rama a GitHub**:
   ```bash
   git push -u origin feature/<ID>-<descripcion-corta>
   ```
7. **Abrir Pull Request hacia `develop`** (nunca directo a `main`):
   ```bash
   gh pr create --base develop --title "<tipo>(<ámbito>): <resumen>" --body-file - <<'EOF'
   ## Issue relacionada
   Closes #<NUMERO>

   ## Resumen de cambios
   - ...

   ## Criterios de aceptación cumplidos
   - [ ] ...

   ## Verificación ejecutada
   - [ ] `dart format` sin cambios pendientes
   - [ ] `flutter analyze` sin errores
   - [ ] `flutter test` pasando
   - [ ] Sin credenciales, secretos ni datos personales reales
   - [ ] Accesibilidad básica revisada (objetivos ≥ 48 dp, texto escalable, `Semantics`)
   EOF
   ```
8. **Revisión cruzada**:
   - Otro integrante debe revisar el PR y confirmar que el CI está en verde antes de hacer merge a `develop`.
   - Preferiblemente usar **Squash and merge** solo si el PR tiene commits de limpieza; si los commits son claros y significativos (meta ≥ 15 por integrante), usar **Merge commit** para conservar el historial individual.
