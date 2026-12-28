# Arquitectura MVVM por features — Yuyay (`S2-T02`)

- **Issue:** #56 (`S2-T02: Consolidar estructura MVVM por features`)
- **Rama:** `feature/S2-T02-estructura-mvvm`

## 1. Capas dentro de cada feature

Cada módulo en `lib/features/<feature>/` mantiene exactamente tres capas:

```text
lib/features/<feature>/
├── domain/        # Entidades, reglas de negocio y contratos (interfaces)
├── data/          # Implementaciones de repositorios (SQLite, Firebase, demos)
└── presentation/  # Pantallas, widgets y ViewModels (estado de UI)
```

### Reglas de dependencia permitidas

| Capa | Puede importar | NO debe importar |
|---|---|---|
| `domain/` | Dart puro, otros archivos de `domain/` | `flutter`, `firebase_*`, `sqflite`, `data/`, `presentation/` |
| `data/` | `domain/`, `shared/services/`, paquetes de persistencia/red | `presentation/` |
| `presentation/` | `domain/`, `core/theme/`, `core/routing/`, `shared/widgets/` | `data/`, `firebase_*`, `sqflite` |

## 2. Raíz de composición (inyección de dependencias)

La conexión entre implementaciones concretas de `data/` y pantallas de `presentation/` se realiza en la capa de enrutamiento/composición (`lib/core/routing/main_shell.dart` y `app_routes.dart`), o mediante Riverpod en sprints posteriores.

- `MainShell` instancia `DemoHistoryRepository` (de `tomas/data/`) y lo inyecta en `HistoryScreen` usando el contrato `HistoryRepository` (de `tomas/domain/`).
- `HistoryScreen` y `HistoryViewModel` no conocen implementaciones concretas de datos.
- La entidad `Medicine` vive en `lib/features/medicamentos/domain/medicine.dart` (reexportada por `medicines_screen.dart` para compatibilidad).

## 3. Verificación automatizada

La prueba `test/unit/architecture/mvvm_boundaries_test.dart` recorre todos los archivos `.dart` de `lib/features/` y valida que ninguna capa viole los límites de dependencia ni acceda directamente a servicios externos desde `domain/` o `presentation/`.
