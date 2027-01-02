import { createRequire } from 'node:module';
import { realpathSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { execFileSync } from 'node:child_process';

const args = process.argv.slice(2);
const development = args[0] === '--development';
if (args.length && (!development || args.length !== 1)) {
  throw new Error('Uso: node backend/semillas.mjs [--development]');
}
const project = development ? 'yuyay-unsaac-dev' : 'demo-yuyay';
const database = `projects/${project}/databases/(default)`;
const endpoint = `/v1/${database}/documents`;
const patientId = 'demo-paciente';

const medicines = [
  {
    id: 'demo-a', name: 'Medicamento A', dose: '1', unit: 'tableta',
    presentation: 'Tableta', frequencyHours: 12, schedule: '08:00',
  },
  {
    id: 'demo-b', name: 'Medicamento B', dose: '5', unit: 'ml',
    presentation: 'Jarabe', frequencyHours: 24, schedule: '09:00',
  },
];
const doses = [
  { id: 'demo-t1', medicamentoId: 'demo-a', scheduledAt: new Date('2026-12-28T08:00:00-05:00'), status: 'confirmed', diferimientos: 0, confirmadaEn: new Date('2026-12-28T08:05:00-05:00') },
  { id: 'demo-t2', medicamentoId: 'demo-b', scheduledAt: new Date('2026-12-28T09:00:00-05:00'), status: 'omitted', diferimientos: 0 },
  { id: 'demo-t3', medicamentoId: 'demo-a', scheduledAt: new Date('2026-12-28T20:00:00-05:00'), status: 'pending', diferimientos: 0 },
];

function field(value) {
  if (value instanceof Date) return { timestampValue: value.toISOString() };
  if (typeof value === 'boolean') return { booleanValue: value };
  if (Number.isInteger(value)) return { integerValue: String(value) };
  return { stringValue: value };
}

function document(path, data) {
  const fields = Object.fromEntries(Object.entries(data).map(([key, value]) => [key, field(value)]));
  return { name: database + '/documents/' + path, fields };
}

const documents = [
  document('usuarios/' + patientId, { nombre: 'Paciente de prueba 1', rol: 'patient' }),
  document('usuarios/demo-paciente-2', { nombre: 'Paciente de prueba 2', rol: 'patient' }),
  document('usuarios/demo-cuidador', { nombre: 'Cuidador de prueba', rol: 'caregiver' }),
  document('vinculos/demo-v1', { pacienteId: patientId, cuidadorId: 'demo-cuidador', activo: true, consentidoEn: new Date('2026-12-27T10:00:00-05:00') }),
  document('vinculos/demo-v2', { pacienteId: 'demo-paciente-2', cuidadorId: 'demo-cuidador', activo: true, consentidoEn: new Date('2026-12-27T10:00:00-05:00') }),
  document('citas/demo-cita', { pacienteId: patientId, fechaHora: new Date('2026-12-30T10:00:00-05:00'), motivo: 'Control', recordatorioEn: new Date('2026-12-30T09:00:00-05:00') }),
  document('adherencia_semanal/demo-paciente-2026-12-28', { pacienteId: patientId, inicioSemana: new Date('2026-12-28T00:00:00-05:00'), confirmadas: 1, vencidas: 2 }),
  ...medicines.map(({ id, ...medicine }) =>
    document('medicamentos/' + id, { pacienteId: patientId, ...medicine, inactive: false })),
  ...doses.map(({ id, ...dose }) =>
    document('tomas/' + id, { pacienteId: patientId, ...dose })),
];

async function connect() {
  if (!development) {
    return async (operation, body) => {
      const response = await fetch('http://127.0.0.1:8080' + endpoint + operation, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', Authorization: 'Bearer owner' },
        body: JSON.stringify(body),
      });
      if (!response.ok) throw new Error(await response.text());
      return response.json();
    };
  }

  // Reutiliza la sesión de Firebase CLI sin copiar credenciales al repositorio.
  const require = createRequire(import.meta.url);
  const binary = realpathSync(execFileSync('which', ['firebase'], { encoding: 'utf8' }).trim());
  const lib = resolve(dirname(binary), '..');
  const account = require(lib + '/auth.js').getProjectDefaultAccount(process.cwd());
  if (!account) throw new Error('Primero inicia sesión con firebase login.');
  await require(lib + '/requireAuth.js').requireAuth({ ...account, project, nonInteractive: true });
  const client = new (require(lib + '/apiv2.js').Client)({ urlPrefix: 'https://firestore.googleapis.com' });
  return async (operation, body) => (await client.post(endpoint + operation, body)).body;
}

const request = await connect();
const existing = await request(':batchGet', { documents: documents.map(item => item.name) });
const current = new Map(existing.filter(row => row.found).map(row => [row.found.name, row.found]));
const writes = documents.map(update => {
  const previous = current.get(update.name);
  if (previous && previous.fields?.demo?.booleanValue !== true) {
    throw new Error('El identificador ya pertenece a otro registro: ' + update.name);
  }
  update.fields.demo = { booleanValue: true };
  return {
    update,
    currentDocument: previous ? { updateTime: previous.updateTime } : { exists: false },
  };
});
await request(':commit', { writes });

async function query(collection) {
  const rows = await request(':runQuery', {
    structuredQuery: {
      from: [{ collectionId: collection }],
      where: {
        fieldFilter: {
          field: { fieldPath: 'pacienteId' },
          op: 'EQUAL',
          value: { stringValue: patientId },
        },
      },
    },
  });
  return rows.filter(row => row.document).map(row => row.document);
}

const stored = await query('medicamentos');
const byId = new Map(stored.map(item => [item.name.split('/').at(-1), item.fields]));
const history = (await query('tomas')).map(({ fields }) => {
  const medicine = byId.get(fields.medicamentoId.stringValue);
  if (!medicine) throw new Error('Toma sin medicamento del paciente.');
  return {
    medicamento: medicine.name.stringValue,
    hora: fields.scheduledAt.timestampValue,
    estado: fields.status.stringValue,
  };
}).sort((a, b) => a.hora.localeCompare(b.hora));
if (stored.length !== medicines.length || history.length !== doses.length) {
  throw new Error('La cantidad de registros del paciente no coincide con la carga.');
}
console.log(project, '· Medicamentos:', stored.length, '· Tomas:', history.length);
console.table(history);
