# Yuyay

Yuyay es un asistente móvil de recordatorios de medicación para personas adultas mayores con enfermedades crónicas del Cusco, Perú. El proyecto forma parte de la asignatura Desarrollo de Software II (IF616BIN) y contribuye al Objetivo de Desarrollo Sostenible 3, Salud y bienestar, específicamente a la meta 3.8.

## Problema

Las personas con tratamientos prolongados pueden olvidar dosis, confundir horarios o administrar varios medicamentos con frecuencias distintas. Los familiares cuidadores suelen enterarse de las omisiones tarde, mientras el personal de salud no dispone de un historial confiable de adherencia.

En el contexto regional, el proyecto considera el envejecimiento poblacional, la alta prevalencia de comorbilidades, la brecha digital y las barreras de acceso a servicios de salud. La solución prioriza adultos mayores, familiares cuidadores y personal de salud de primer nivel.

## Objetivo

Desarrollar una aplicación móvil funcional en Flutter que facilite el cumplimiento de horarios de medicación mediante alarmas, confirmación sencilla de tomas, historial de adherencia y avisos al familiar cuidador.

### Objetivos específicos

1. Elicitar y priorizar requerimientos mediante cinco entrevistas y quince encuestas.
2. Diseñar una interfaz accesible, navegable y bilingüe español–quechua.
3. Implementar la arquitectura MVVM con Riverpod y Firebase.
4. Ejecutar pruebas unitarias, de widget, integración y usabilidad.
5. Entregar documentación técnica, APK firmado y evidencia de funcionamiento.

## Usuarios

### Persona adulta mayor

Usuario principal con enfermedades crónicas, posible baja visión y baja alfabetización digital. Necesita recibir recordatorios claros, confirmar una toma sin escribir y utilizar botones grandes.

### Familiar cuidador

Registra y supervisa el tratamiento, recibe alertas de omisiones y consulta el progreso semanal del paciente.

### Administrador

Personal de salud o responsable del despliegue que valida el catálogo y consulta información agregada.

## Funcionalidades

1. Registro, inicio de sesión, recuperación de contraseña y cierre de sesión con control de roles.
2. Registro, edición, desactivación y consulta de medicamentos.
3. Programación de alarmas locales por frecuencia y horario.
4. Confirmación de tomas con un botón grande, diferimiento y declaración de omisión.
5. Historial semanal con porcentaje de adherencia y detalle por día.
6. Vinculación con cuidadores y alertas push ante una toma omitida.
7. Registro de citas médicas con recordatorio anticipado.
8. Ajustes de tamaño de texto, velocidad de voz e idioma.

## Requerimientos principales

- Android 8.0 o superior como plataforma principal; también se generaron scaffolds para Web, Linux y Windows.
- Objetivos táctiles de al menos 48 dp y botón de confirmación de 72 dp.
- Texto escalable hasta 1.5, contraste AA y compatibilidad con TalkBack.
- Alarmas locales, persistencia SQLite y sincronización posterior.
- Interfaz en español y quechua cusqueño.
- Dos roles funcionales: paciente/cuidador y administrador.
- Backend con autenticación, datos, reglas de seguridad y mensajería.
- Sin credenciales ni datos personales reales en el repositorio.
- Doce pruebas unitarias o de widget y una prueba de integración como meta.

## Arquitectura

La arquitectura prevista es **MVVM organizada en tres capas**. En Android, la aplicación prioriza el almacenamiento local para que las pantallas, alarmas y confirmaciones sigan funcionando sin conexión. Los otros targets están habilitados en el scaffold; su paridad funcional y los servicios específicos de cada plataforma aún no están implementados ni validados.

```text
Presentación (pantallas y ViewModels con Riverpod)
                    |
                    v
Dominio (entidades, reglas de negocio y casos de uso)
                    |
                    v
Datos (repositorios y fuentes locales/remotas)
             |                  |
             v                  v
     SQLite + cola        Firebase SDK
                                |
                                v
                 Authentication / Firestore
                                |
                                v
             Cloud Functions -> Firebase Cloud Messaging
```

- **Presentación:** pantallas accesibles y estado de UI; no accede directamente a Firebase ni a SQLite.
- **Dominio:** entidades y casos de uso independientes de Flutter y Firebase; contiene reglas como calcular adherencia y cambiar el estado de una toma.
- **Datos:** implementaciones de repositorios, base local SQLite, cola de sincronización y adaptadores de Firebase.
- **Servicios del dispositivo:** alarmas y notificaciones locales, voz y conectividad.
- **Backend:** Authentication gestiona identidad; Firestore almacena datos; Functions procesa eventos confiables; FCM entrega alertas al cuidador.

Las escrituras se guardan primero en SQLite y se anotan en una cola con identificadores únicos. Al recuperar conectividad, la cola se procesa en orden; los identificadores permiten reintentar sin duplicar operaciones. La alerta al cuidador puede retrasarse mientras el dispositivo del paciente permanezca desconectado.

## Estructura del repositorio

Esta estructura ya está creada. Los módulos de `lib/` existen como carpetas base; todavía no implican que las funcionalidades estén implementadas.

```text
.
├── android/                         # Proyecto nativo Android y permisos
├── linux/                           # Runner de escritorio Linux
├── windows/                         # Runner de escritorio Windows
├── web/                              # Entrada y recursos de Web
├── docs/
│   ├── adr/                          # Decisiones de arquitectura
│   └── diagramas/                    # Diagramas editables
├── backend/
│   └── functions/                    # Cloud Functions de Firebase
├── integration_test/                 # Flujos de extremo a extremo
├── lib/
│   ├── core/
│   │   ├── config/                   # Configuración de Firebase y entorno
│   │   ├── routing/                  # Rutas nombradas y control de acceso
│   │   ├── theme/                    # Tema Material 3 y accesibilidad
│   │   └── l10n/                     # Recursos español/quechua
│   ├── features/
│   │   ├── auth/
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   ├── medicamentos/             # CRUD de medicamentos
│   │   ├── tomas/                    # Alarmas, confirmación y adherencia
│   │   ├── citas/                    # Citas y recordatorios
│   │   ├── cuidador/                 # Vínculos, panel y alertas
│   │   └── ajustes/                  # Texto, idioma, voz y privacidad
│   ├── shared/
│   │   ├── services/                 # Notificaciones, voz y conectividad
│   │   └── widgets/                  # Componentes accesibles reutilizables
│   └── main.dart
├── test/
│   ├── unit/                         # Casos de uso y reglas del dominio
│   └── widget/                       # Pruebas de interfaz
├── .github/workflows/                # Workflows de CI (pendientes de configurar)
├── .vscode/settings.json             # Ocultar cachés y archivos generados en Explorer
├── analysis_options.yaml              # Reglas del analizador Dart
├── .gitignore
├── README.md
└── pubspec.yaml
```

Cada feature mantiene sus componentes de datos, dominio y presentación dentro de su módulo. Las pruebas deben seguir la misma separación para que sea fácil encontrar el test del componente correspondiente.

## Tecnologías

| Área | Tecnología prevista | Uso |
|---|---|---|
| Aplicación | Flutter (canal stable) y Dart 3 | Targets Android, Web, Linux y Windows con null safety |
| Estado | `flutter_riverpod` | Estado predecible e inyección de dependencias |
| Navegación | Rutas nombradas de Flutter | Navegación y protección de rutas por rol |
| Backend | Firebase Authentication, Cloud Firestore | Cuentas, roles y datos remotos |
| Funciones backend | Firebase Cloud Functions | Procesar omisiones y solicitar alertas confiables |
| Push | Firebase Cloud Messaging (`firebase_messaging`) | Notificaciones al cuidador |
| Persistencia local | SQLite (`sqflite`) | Medicamentos, tomas, citas y cola sin conexión |
| Alarmas/notificaciones | `flutter_local_notifications` | Alarmas locales y recordatorios de citas |
| Conectividad | `connectivity_plus` | Detectar cambios de red para sincronizar |
| Voz | `flutter_tts` y audios pregrabados | Lectura en español y frases críticas en quechua |
| Gráficos | `fl_chart` | Historial semanal de adherencia |
| Idiomas | `flutter_localizations`, archivos ARB e `intl` | Interfaz en español y quechua |
| Diseño | Material 3 y Figma | Sistema visual y prototipo navegable |
| Calidad | `flutter_test`, GitHub Actions | Pruebas y análisis automatizado |

Se instalarán versiones estables compatibles al crear el proyecto y se registrarán en `pubspec.lock`. Las dependencias finales deberán justificarse y probarse en el repositorio; esta lista describe el stack previsto, no dependencias ya configuradas.

## Configuración inicial prevista

### Herramientas de desarrollo

- Flutter estable con Dart 3.
- Android Studio y Android SDK para compilar y ejecutar en emuladores o dispositivos.
- Git y una cuenta Firebase para el backend.
- Ejecutar `flutter doctor -v` después de instalar Flutter y resolver los requisitos que reporte el entorno.

El scaffold Flutter está inicializado para Android, Web, Linux y Windows. `lib/main.dart` contiene únicamente la aplicación base con Material 3; las funcionalidades y dependencias del producto todavía están pendientes. Ejecutar `flutter pub get` para resolver las dependencias actuales.

### Android

- `minSdk`: API 26 (Android 8.0), según el alcance aprobado.
- Configurar el identificador de aplicación antes de registrar la app en Firebase.
- Solicitar permiso de notificaciones en Android 13 o posterior (`POST_NOTIFICATIONS`).
- Para alarmas exactas en Android 12 o posterior, revisar la elegibilidad y solicitar el permiso de alarmas exactas apropiado para la app; explicar al usuario por qué se requiere.
- Declarar el permiso de reinicio del dispositivo (`RECEIVE_BOOT_COMPLETED`) si se reprograman alarmas tras reiniciar.
- Probar alarmas y notificaciones en dispositivos físicos con diferentes versiones de Android y políticas de batería.

### Web, Linux y Windows

- **Web:** ejecutar y probar en Chrome; verificar diseño adaptable, navegación y compatibilidad de cada dependencia con Web.
- **Linux:** compilar desde Linux con las herramientas de escritorio requeridas por Flutter (CMake, Ninja y bibliotecas GTK de desarrollo).
- **Windows:** compilar desde Windows con Visual Studio y la carga de trabajo «Desktop development with C++». El runner se puede generar desde otros sistemas, pero el ejecutable Windows debe compilarse y probarse en Windows.
- Alarmas exactas, reinicio del dispositivo y ciertas notificaciones son capacidades específicas de Android; no se consideran disponibles en Web o escritorio sin una implementación equivalente.
- Generar las plataformas no equivale a certificar soporte funcional: cada target debe validarse antes de declararse listo.

### Firebase

1. Crear proyectos separados de desarrollo y producción.
2. Registrar la aplicación Android usando el identificador de aplicación acordado.
3. Habilitar Authentication y el método de acceso elegido; crear Firestore y aplicar reglas e índices.
4. Configurar FCM para las alertas y Functions para procesar tomas omitidas. Cloud Functions puede requerir el plan Blaze; confirmar el costo antes de habilitarlo.
5. Inicializar Firebase con FlutterFire CLI. La configuración cliente generada (por ejemplo, `firebase_options.dart`) no contiene claves privadas, pero debe revisarse y sus claves de API restringirse. El archivo `google-services.json` está excluido por `.gitignore`; no quitar esa exclusión sin acordar cómo se gestionará de forma segura en desarrollo y CI.
6. Usar cuentas y datos sintéticos en desarrollo. Nunca versionar cuentas de servicio, claves privadas, almacenes de firma ni secretos del backend.

La configuración cliente de Firebase identifica el proyecto, pero no sustituye las reglas de seguridad. Las claves deben restringirse y las reglas de Firestore deben comprobar identidad, propiedad del dato y vínculo activo de cuidador.

### Calidad y flujo local

Para verificar el scaffold y los cambios de Flutter, ejecutar:

```bash
flutter pub get
dart format .
flutter analyze
flutter test
```

GitHub Actions ejecutará análisis y pruebas en los pull requests. Las pruebas que dependan de Firebase deberán usar Firebase Emulator Suite o dobles de prueba; no deben depender de datos reales de producción.

### Archivos y secretos

`Yuyay_Informe.pdf` se versiona como documentación del proyecto. `.gitignore` excluye archivos generados, configuración nativa sensible y almacenes de firma. Antes de cada publicación, comprobar que no se hayan agregado claves privadas, tokens, datos personales o archivos de firma. No usar secretos incrustados en la app cliente como sustituto de reglas de autorización en el servidor.

## Modelo de datos

Las principales colecciones son:

- `usuarios`
- `medicamentos`
- `tomas`
- `citas`
- `adherencia_semanal`
- `vinculos`

Cada toma puede estar pendiente, confirmada, diferida u omitida. Una toma sin respuesta transcurridos 60 minutos pasa a omitida. Las tomas pueden diferirse hasta dos veces por 10 minutos.

La adherencia semanal se calcula como:

```text
tomas confirmadas / tomas programadas vencidas * 100
```

La meta referencial del piloto es alcanzar al menos 80 % de adherencia.

## Flujo principal

1. El usuario configura un medicamento y sus horarios.
2. El dispositivo programa la alarma local.
3. La alarma muestra la dosis y una acción principal clara.
4. El paciente confirma, difiere u omite la toma.
5. El estado se guarda localmente y se sincroniza con Firebase.
6. El historial actualiza el porcentaje de adherencia.
7. Si se registra una omisión, el cuidador vinculado recibe una alerta.

## Alcance

### Incluido

- Aplicación Android como target funcional principal.
- Scaffolds de Web, Linux y Windows; la paridad de funcionalidades entre targets queda pendiente de validación.
- Gestión de medicamentos, horarios, tomas y citas.
- Alarmas locales y lectura por voz.
- Historial semanal.
- Alerta al cuidador.
- Dos roles con control de acceso.
- Firebase desplegado.
- Modo sin conexión.
- Español y quechua.
- Pruebas y documentación.

### Excluido

- Dispensación o venta de medicamentos.
- Telemedicina.
- Identificación de fármacos por fotografía.
- Integración con historias clínicas institucionales.
- Pagos.
- Publicación en tiendas.
- iOS.
- Recomendaciones clínicas, ajuste de dosis o prescripción.
- Datos personales reales de pacientes; las demostraciones usan datos sintéticos o anonimizados.

## Metodología

Se utiliza Scrum adaptado a un equipo de tres integrantes:

- Un sprint inicial.
- Cuatro sprints de dos semanas.
- Un cierre para demostración y defensa.
- Reuniones diarias de quince minutos.
- Planificación, revisión y retrospectiva al cierre de cada sprint.
- Tablero en GitHub Projects.
- Ramas por funcionalidad y pull requests revisados.
- GitHub Actions para análisis estático y pruebas.

### Equipo

- **Ronaldo Ticona Jancco (211816):** Scrum Master y desarrollo Flutter.
- **Nayeli Constatina Labra Huaita (195048):** Product Owner y backend Firebase.
- **Ronal Franklin Choquenaira Garcia (174941):** QA, UX y validación con usuarios.

Todos los integrantes participan en el desarrollo, las pruebas, la documentación y la defensa individual de su código.

## Trazabilidad

El proyecto vincula cada objetivo con requerimientos, historias de usuario, pruebas y evidencias:

| Objetivo | Historias | Evidencias |
|---|---|---|
| Elicitación | Backlog priorizado | Consentimientos, entrevistas y encuestas |
| Interfaz accesible | HU08 y módulos de presentación | Prototipo Figma, capturas y pruebas de contraste |
| Implementación | HU01–HU07 | APK, repositorio y backend |
| Pruebas y usabilidad | Todas | Reportes, integración y SUS |
| Documentación y sustentación | — | Informe, manuales, video y póster |

## Plan de validación

La validación combina:

- Cinco entrevistas semiestructuradas con cuidadores y personal de salud.
- Quince encuestas a hogares con personas adultas mayores.
- Observación contextual en farmacias o salas de espera.
- Prueba de usabilidad con cinco usuarios.
- Análisis de documentos oficiales y antecedentes.

Toda investigación con personas utiliza consentimiento informado, voluntariedad, anonimización y códigos de participante. Las personas iniciales de diseño son hipótesis que pueden corregirse con los hallazgos.

### Ajuste por hallazgos

Si las primeras entrevistas contradicen una persona o supuesto del diseño, el equipo debe:

1. Registrar el hallazgo y su evidencia.
2. Identificar la hipótesis que fue incorrecta.
3. Actualizar la persona y su recorrido.
4. Ajustar el backlog y los criterios de aceptación.
5. Modificar el prototipo y sus flujos.
6. Revalidar el cambio con usuarios.
7. Documentar la decisión y el impacto en el informe.

## Riesgos principales

- Restricciones de batería o permisos que impidan disparar alarmas.
- Dificultad para reclutar adultos mayores.
- Alcance excesivo para un equipo reducido.
- Integración tardía de Firebase.
- Dependencia de un único integrante en módulos críticos.
- Variabilidad del quechua cusqueño.
- Retraso de alertas cuando el dispositivo no tiene conexión.
- Costos o plan de facturación necesario para Cloud Functions.

Las mitigaciones incluyen pruebas tempranas en dispositivos físicos, backlog congelado, MoSCoW, revisión cruzada, emparejamiento rotativo y validación del glosario con hablantes nativos.

## Estado del proyecto

Esta etapa corresponde a la propuesta técnica consolidada de las entregas E0, E1 y E2:

- [x] Scaffold Flutter inicializado para Android, Web, Linux y Windows.
- [ ] Funcionalidades del producto implementadas.
- [ ] Backend Firebase configurado.
- [ ] Prototipo navegable publicado.
- [ ] Entrevistas y encuestas realizadas.
- [ ] Consentimientos recopilados.
- [ ] APK firmado generado.
- [ ] Prueba de usabilidad completada.
- [ ] Informe final documentado.

## Privacidad y seguridad

- No se almacenan nombres, documentos ni datos clínicos reales en demostraciones.
- Los datos demostrativos son sintéticos o anonimizados.
- Las reglas de Firestore deben aplicar autorización por usuario y vínculo activo.
- Las credenciales, claves de API y almacenes de firma no deben versionarse.
- Se informa al usuario sobre el uso y tratamiento de sus datos desde el primer inicio.

## Equipo y asignatura

- Asignatura: Desarrollo de Software II (IF616BIN).
- Docente: Collantes Valer, Yover.
- Institución: Universidad Nacional de San Antonio Abad del Cusco.
- Semestre: 2026-2.
