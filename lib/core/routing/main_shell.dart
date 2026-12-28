import 'package:flutter/material.dart';

import '../../features/ajustes/presentation/settings_screen.dart';
import '../../features/medicamentos/presentation/medicines_screen.dart';
import '../../features/tomas/data/demo_history_repository.dart';
import '../../features/tomas/domain/toma.dart';
import '../../features/tomas/presentation/history_screen.dart';
import '../../features/tomas/presentation/home_screen.dart';
import 'app_routes.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 0, this.historyRepository});

  final int initialIndex;
  final HistoryRepository? historyRepository;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _selectedIndex;
  late final HistoryRepository _historyRepository;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    final now = DateTime.now();
    _historyRepository =
        widget.historyRepository ?? DemoHistoryRepository(now: now);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeScreen(),
      const MedicinesScreen(),
      HistoryScreen(repository: _historyRepository),
      SettingsScreen(
        onLogout: () {
          final navigator = Navigator.of(context);
          navigator.pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
        },
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        height: 68,
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        indicatorColor: const Color(0xFFE5EEF6),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.medication_outlined),
            selectedIcon: Icon(Icons.medication),
            label: 'Medicinas',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Historial',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Ajustes',
          ),
        ],
      ),
    );
  }
}
