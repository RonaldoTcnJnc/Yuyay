---
name: yuyay-flutter-feature
description: >-
  Use this skill when implementing or modifying Flutter screens, widgets,
  ViewModels, domain logic, repositories, or tests in the Yuyay project.
  Enforces MVVM layered architecture per feature, conflict-free team
  boundaries, accessibility requirements for older adults, and verification commands.
---

# Desarrollo de features Flutter — Yuyay

Guía para construir funcionalidades en Yuyay respetando la arquitectura **MVVM en tres capas** y los requerimientos de accesibilidad definidos en `README.md` y `Yuyay_Informe.pdf`.

## 1. Estructura por feature (evita conflictos entre colaboradores)

Cada historia o módulo vive aislado dentro de `lib/features/<feature>/`:

```text
lib/features/<feature>/
├── data/          # Repositorios, SQLite, adaptadores Firebase, semillas temporales
├── domain/        # Entidades, reglas de negocio y casos de uso (sin Flutter ni Firebase)
└── presentation/  # Pantallas accesibles, widgets propios del feature y estado de UI
```

Features existentes: `auth`, `medicamentos`, `tomas`, `citas`, `cuidador`, `ajustes`.

### Reglas de aislamiento en equipo
- **Presentación** no accede directamente a Firebase ni a SQLite.
- **Dominio** no importa `package:flutter/...` ni paquetes de Firebase.
- **Archivos compartidos de alto riesgo de conflicto**: `lib/main.dart`, `lib/core/routing/`, `lib/core/theme/`, `pubspec.yaml` y `pubspec.lock`.
  - Si necesitas registrar una ruta o dependencia nueva, haz cambios mínimos y coordínalo con `RonaldoTcnJnc`.
- **Cero datos hardcodeados en `lib/`:** las pantallas y ViewModels reciben entidades y contratos de repositorio por inyección de dependencias. Los datos de prueba (fakes, listas de ejemplo) deben vivir únicamente dentro de `test/`.

## 2. Estándares de accesibilidad (obligatorios en UI)

Yuyay está diseñado para personas adultas mayores con posible baja visión y baja alfabetización digital:

- **Objetivos táctiles:** mínimo `48 x 48 dp` en botones y controles interactivos.
- **Botón principal de confirmación de toma:** mínimo `72 dp` de alto.
- **Escalado de texto:** probar diseño con `textScaler` hasta `1.5` sin desbordamientos (`overflow`).
- **Contraste:** cumplir nivel **AA** usando los colores de `lib/core/theme/app_colors.dart` y estilos de `app_theme.dart`.
- **TalkBack / lectores de pantalla:** agregar `Semantics` o `semanticLabel` claros en íconos, gráficos y acciones sin texto visible.
- **Idiomas (ES / Quechua):** evitar concatenar cadenas rígidas que dificulten la futura localización con archivos ARB.

## 3. Pruebas mínimas por cambio

Ubica cada prueba en espejo con `lib/`:

- Reglas de negocio / casos de uso → `test/unit/<feature>/..._test.dart`
- Pantallas y widgets → `test/widget/<feature>/..._test.dart`

Para pantallas, verifica al menos:
1. Renderizado sin excepciones.
2. Textos/acciones principales visibles.
3. Navegación o interacción principal.
4. Ausencia de overflow en pantalla pequeña y/o con texto escalado si aplica.

## 4. Validación antes de hacer commit / PR

Ejecuta siempre en este orden desde la raíz del proyecto:

```bash
dart format lib test
flutter analyze
flutter test
```

No des por terminada una tarea si alguno de estos tres comandos falla.
