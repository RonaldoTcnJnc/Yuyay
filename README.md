# Yuyay

Yuyay es un asistente móvil de recordatorios de medicación para personas adultas mayores con enfermedades crónicas del Cusco, Perú. El proyecto forma parte de la asignatura Desarrollo de Software II (IF616BIN) y contribuye al Objetivo de Desarrollo Sostenible 3, Salud y bienestar, específicamente a la meta 3.8.

## Problema

Las personas con tratamientos prolongados pueden olvidar dosis, confundir horarios o administrar varios medicamentos con frecuencias distintas. Los familiares cuidadores suelen enterarse de las omisiones tarde, mientras el personal de salud no dispone de un historial confiable de adherencia.

En el contexto regional, el proyecto considera la envejecimiento poblacional, la alta prevalencia de comorbilidades, la brecha digital y las barreras de acceso a servicios de salud. La solución prioriza adultos mayores, familiares cuidadores y personal de salud de primer nivel.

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

- Android 8.0 o superior.
- Objetivos táctiles de al menos 48 dp y botón de confirmación de 72 dp.
- Texto escalable hasta 1.5, contraste AA y compatibilidad con TalkBack.
- Alarmas locales, persistencia SQLite y sincronización posterior.
- Interfaz en español y quechua cusqueño.
- Dos roles funcionales: paciente/cuidador y administrador.
- Backend con autenticación, datos, reglas de seguridad y mensajería.
- Sin credenciales ni datos personales reales en el repositorio.
- Doce pruebas unitarias o de widget y una prueba de integración como meta.

## Arquitectura

El sistema utiliza:

- **Cliente:** Flutter y Dart.
- **Gestión de estado:** Riverpod.
- **Patrón:** MVVM sobre tres capas: presentación, dominio y datos.
- **Backend:** Firebase Authentication, Cloud Firestore, Cloud Functions y Firebase Cloud Messaging.
- **Persistencia local:** SQLite mediante `sqflite`.
- **Diseño:** Material 3 y rutas nombradas.
- **Accesibilidad:** Semantics, texto escalable, contraste AA, voz y controles grandes.
- **Internacionalización:** español y quechua, con contenido crítico validado por hablantes nativos.
- **Prototipo:** Figma.

La persistencia local replica las entidades críticas y conserva una cola de operaciones pendientes. Cuando se recupera la conexión, las operaciones se aplican a Firestore en orden y se resuelven con identificadores únicos para evitar duplicados.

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

- Aplicación Android.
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

- [ ] Implementación Flutter iniciada.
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
