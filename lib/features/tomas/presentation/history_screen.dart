import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/page_header.dart';
import '../data/demo_history_repository.dart';
import '../domain/toma.dart';
import 'history_view_model.dart';

const _days = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
const _fullDays = [
  'Lunes',
  'Martes',
  'Miércoles',
  'Jueves',
  'Viernes',
  'Sábado',
  'Domingo',
];
const _secondary = AppColors.textSecondary;
const _darkGreen = AppColors.greenDark; // contraste AA sobre greenLight

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({this.repository, this.now, super.key});

  final HistoryRepository? repository;
  final DateTime? now;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late final HistoryViewModel _model;

  @override
  void initState() {
    super.initState();
    final now = widget.now ?? DateTime.now();
    _model = HistoryViewModel(
      repository: widget.repository ?? DemoHistoryRepository(now: now),
      now: now,
    )..load();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 470),
          child: ListenableBuilder(
            listenable: _model,
            builder: (context, _) => ListView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 18),
              children: [
                const PageHeader(eyebrow: 'TU PROGRESO', title: 'Historial'),
                const SizedBox(height: 18),
                _weekSelector(),
                const SizedBox(height: 12),
                ..._content(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _weekSelector() {
    final start = _model.weekStart;
    final end = DateTime(start.year, start.month, start.day + 6);
    return Row(
      children: [
        IconButton(
          tooltip: 'Semana anterior',
          onPressed: () => _model.changeWeek(-1),
          icon: const Icon(Icons.chevron_left, size: 32),
        ),
        Expanded(
          child: Text(
            '${start.day}/${start.month} al ${end.day}/${end.month}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: AppColors.navy,
            ),
          ),
        ),
        IconButton(
          tooltip: 'Semana siguiente',
          onPressed: _model.isCurrentWeek ? null : () => _model.changeWeek(1),
          icon: const Icon(Icons.chevron_right, size: 32),
        ),
      ],
    );
  }

  List<Widget> _content() {
    if (_model.isLoading) {
      return const [
        Center(child: CircularProgressIndicator(semanticsLabel: 'Cargando')),
      ];
    }
    if (_model.hasError) {
      return [
        const Text('No se pudo cargar el historial.'),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: _model.load,
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(56),
          ),
          child: const Text('Reintentar'),
        ),
      ];
    }

    final day = _model.selectedDay;
    final details = day == null
        ? _model.tomas.where(
            (t) =>
                t.status == TomaStatus.omitted ||
                t.status == TomaStatus.deferred,
          )
        : _model.tomasOfDay(day);
    final hasOmission = _model.tomas.any((t) => t.status == TomaStatus.omitted);

    return [
      _summaryCard(),
      const SizedBox(height: 16),
      if (_model.tomas.isEmpty)
        const Text(
          'No hay tomas registradas en esta semana.',
          style: TextStyle(fontSize: 17, color: AppColors.navy),
        )
      else ...[
        if (hasOmission) ...[
          const _Notice(
            icon: Icons.warning_amber_rounded,
            color: AppColors.amberLight,
            text: 'Hubo tomas omitidas. Coméntalo en tu consulta.',
          ),
          const SizedBox(height: 16),
        ],
        const Text(
          'Detalle',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 8),
        _dayFilter(),
        const SizedBox(height: 8),
        if (details.isEmpty)
          const Text('No hay tomas para mostrar.')
        else
          for (final toma in details) _TomaTile(toma: toma),
      ],
      const SizedBox(height: 12),
      _Notice(
        icon: Icons.bar_chart,
        color: AppColors.blueLight,
        text: 'Semanas con 80 % o más: ${_model.goodWeeks} de 4',
      ),
    ];
  }

  Widget _summaryCard() {
    final adherence = _model.adherence;
    final (label, icon, color, background) = switch (adherence) {
      _ when _model.tomas.isEmpty => (
        'Sin tomas',
        Icons.info_outline,
        AppColors.navy,
        AppColors.blueLight,
      ),
      >= 80 => (
        'Muy bien',
        Icons.check_circle_outline,
        _darkGreen,
        AppColors.greenLight,
      ),
      _ => (
        'Puedes mejorar',
        Icons.warning_amber_rounded,
        AppColors.navy,
        AppColors.amberLight,
      ),
    };

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Adherencia',
            style: TextStyle(fontSize: 17, color: _secondary),
          ),
          Text(
            '${adherence.round()}%',
            style: const TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.w800,
              color: AppColors.navy,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    style: TextStyle(color: color, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var weekday = 1; weekday <= 7; weekday++)
                Expanded(child: _bar(weekday)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bar(int weekday) {
    final tomas = _model.tomasOfDay(weekday);
    final confirmed = tomas
        .where((t) => t.status == TomaStatus.confirmed)
        .length;
    final omitted = tomas.where((t) => t.status == TomaStatus.omitted).length;
    final ratio = tomas.isEmpty ? 0.0 : confirmed / tomas.length;

    return Semantics(
      label:
          '${_fullDays[weekday - 1]}: $confirmed de ${tomas.length} '
          'tomas confirmadas, $omitted omitidas',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 24,
              child: omitted > 0
                  ? const Icon(
                      Icons.warning_amber_rounded,
                      size: 22,
                      color: AppColors.red,
                    )
                  : null,
            ),
            Container(
              height: 100,
              alignment: Alignment.bottomCenter,
              color: const Color(0xFFF1F4F7),
              child: Container(
                key: Key('bar-$weekday'),
                // Un día con omisión siempre muestra algo de barra.
                height: omitted > 0 && ratio == 0 ? 12 : 100 * ratio,
                color: omitted > 0 ? AppColors.amber : AppColors.blue,
              ),
            ),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                _days[weekday - 1],
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dayFilter() {
    return Wrap(
      spacing: 8,
      children: [
        ChoiceChip(
          label: const Text('Omitidas y diferidas'),
          selected: _model.selectedDay == null,
          onSelected: (_) => _model.selectDay(null),
        ),
        for (var weekday = 1; weekday <= 7; weekday++)
          ChoiceChip(
            label: Text(_days[weekday - 1]),
            selected: _model.selectedDay == weekday,
            onSelected: (_) => _model.selectDay(weekday),
          ),
      ],
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.navy),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.navy,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TomaTile extends StatelessWidget {
  const _TomaTile({required this.toma});

  final Toma toma;

  @override
  Widget build(BuildContext context) {
    final (label, icon) = switch (toma.status) {
      TomaStatus.confirmed => ('Confirmada', Icons.check_circle_outline),
      TomaStatus.deferred => ('Diferida', Icons.schedule),
      TomaStatus.omitted => ('Omitida', Icons.warning_amber_rounded),
      TomaStatus.pending => ('Pendiente', Icons.hourglass_empty),
    };
    final at = toma.scheduledAt;
    final time =
        '${at.hour.toString().padLeft(2, '0')}:'
        '${at.minute.toString().padLeft(2, '0')}';

    return Card(
      child: ListTile(
        leading: Icon(icon, color: AppColors.blueDark),
        title: Text(toma.medicine),
        subtitle: Text('${_fullDays[at.weekday - 1]} $time · $label'),
      ),
    );
  }
}
