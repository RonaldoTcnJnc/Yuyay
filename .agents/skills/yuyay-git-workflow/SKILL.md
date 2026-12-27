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
| `feature/S<N>-<ID>-<slug>` | Una rama por tarea o historia, **siempre con el prefijo del sprint** | Ejemplos: `feature/S1-T02-navegacion-base`, `feature/S2-T02-estructura-mvvm`, `feature/S3-HU03-programar-alarmas`, `feature/S3-HU04-confirmar-toma`. |
| `fix/S<N>-<ID>-<slug>` | Corrección puntual de un bug | Ejemplo: `fix/S1-T09-overflow-login`. |
| `docs/<tema>` | Documentación independiente del código | Ejemplo: `docs/informe-latex`. |

> **Nunca** hagas `git push --force` en `main` ni `develop`.

## 2. Convención de commits

Cada integrante debe acumular **commits significativos** (meta del informe: **≥ 15 commits significativos** y al menos **1 PR propio**).

- **Regla obligatoria — 1 commit por subtarea (`HUXX-TX` o `SX-TXX`):** nunca agrupes varias subtareas en un solo commit. Incluye el ID de la subtarea al final del mensaje entre paréntesis.
  - Ejemplos:
    - `feat(tomas): implementar estados y reglas de cada toma (HU04-T1)`
    - `feat(tomas): construir pantalla de alarma de 72 dp y AlarmViewModel (HU04-T3)`
    - `test(tomas): añadir pruebas unitarias y de widget de alarma y toma (HU04-T4)`
- **Cero datos hardcodeados en `lib/`:** las entidades y repositorios se inyectan por contrato; los datos de prueba viven únicamente en `test/`.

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
2. **Sincronizar `develop` y crear la rama de la tarea (con prefijo de sprint `S<N>-`)**:
   ```bash
   git fetch origin
   git checkout develop
   git pull origin develop
   git checkout -b feature/S<N>-<ID>-<descripcion-corta>
   ```
3. **Desarrollar en incrementos pequeños (1 commit por subtarea)**:
   - Mantén los cambios dentro de las carpetas de tu feature/tarea para no chocar con otros colaboradores.
   - Haz **un commit separado por cada subtarea** (`HUXX-TX` / `SX-TXX`) indicando el ID en el mensaje.
4. **Verificar que no haya secretos ni datos reales antes de confirmar**:
   - Nunca agregues `google-services.json`, `*.jks`, `*.keystore`, tokens, cuentas de servicio ni datos personales reales.
   - Revisa `git status` y `git diff --staged`.
5. **Ejecutar validaciones locales obligatorias (siempre antes de hacer commit/push)**:
   ```bash
   dart format --output=none --set-exit-if-changed lib test
   flutter analyze --no-fatal-infos
   flutter test
   ```
   Corrige cualquier error o advertencia antes de subir la rama.
   *(En este entorno Linux, si `flutter` no está en el `PATH`, usa `/home/ronal/development/flutter/bin/flutter` y `/home/ronal/development/flutter/bin/dart`.)*
6. **Subir la rama a GitHub** (solo cuando se apruebe publicar):
   ```bash
   git push -u origin feature/S<N>-<ID>-<descripcion-corta>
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
   - Usar **Merge commit** (`gh pr merge <PR> --merge`) para conservar el historial individual de commits por subtarea (meta ≥ 15 por integrante).
   - **No eliminar ramas** (ni locales ni remotas) salvo que el equipo lo pida explícitamente.
