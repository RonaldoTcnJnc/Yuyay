# S1-T04 · Datos sintéticos de Firestore

El script necesita Node.js 18 o posterior. Por defecto usa el emulador local de Firestore del proyecto `demo-yuyay`. La opción `--development` selecciona exclusivamente el proyecto de desarrollo `yuyay-unsaac-dev`.

## Ejecución

Iniciar Firestore con la configuración de S1-T03, desde la raíz del proyecto que contiene `firebase.json`.

```bash
firebase emulators:start --project demo-yuyay --only firestore
```

En otra terminal, desde la raíz del proyecto, ejecutar dos veces

```bash
node backend/semillas.mjs
```

Cada ejecución escribe los mismos doce documentos en una operación atómica. Se pueden cambiar las dosis y los horarios conservando los identificadores. Si un identificador ya existe sin la marca `demo: true`, la carga se detiene. Firestore comprueba la versión de cada documento antes de escribir para evitar sobrescribir cambios concurrentes. La consulta recupera medicamentos y tomas del paciente y genera el historial a partir de los documentos leídos.

## Proyecto de desarrollo

Usar Firebase CLI 15.36.0 instalada mediante npm y una cuenta con acceso de escritura a Firestore. Si la sesión no está iniciada, ejecutar `firebase login`. La carga reutiliza la sesión de la CLI y no requiere guardar claves en el repositorio.

```bash
node backend/semillas.mjs --development
```

## Evidencia del 2 de enero de 2027

Se realizaron dos cargas en el emulador y dos en [Firestore de desarrollo](https://console.firebase.google.com/project/yuyay-unsaac-dev/firestore/databases/-default-/data). En el emulador se verificó además que un documento de otro paciente conservó su contenido y su fecha de actualización.

| Colección | Identificadores |
| --- | --- |
| usuarios | demo-paciente, demo-paciente-2, demo-cuidador |
| vinculos | demo-v1, demo-v2 |
| medicamentos | demo-a, demo-b |
| tomas | demo-t1, demo-t2, demo-t3 |
| citas | demo-cita |
| adherencia_semanal | demo-paciente-2026-12-28 |

## Historial consultado

Cada consulta devolvió dos medicamentos y tres tomas para `demo-paciente`. Los horarios del historial se muestran en UTC en la consola. La tabla usa la hora de Lima.

| Medicamento | Hora local del 28 de diciembre de 2026 | Estado |
| --- | --- | --- |
| Medicamento A | 08:00 | confirmed |
| Medicamento B | 09:00 | omitted |
| Medicamento A | 20:00 | pending |

La consulta se realiza desde el script con acceso administrativo. El acceso desde la aplicación requiere las reglas y los repositorios correspondientes.

Los dos pacientes están vinculados al mismo cuidador ficticio. Los medicamentos y las tomas de ejemplo corresponden al primer paciente.

Los identificadores de usuario son ficticios y todavía no corresponden a cuentas de Firebase Authentication. El resumen semanal es un ejemplo calculado a partir de las dos tomas vencidas.
