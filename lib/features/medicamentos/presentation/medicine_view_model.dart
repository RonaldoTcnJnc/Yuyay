import 'dart:async';

import 'package:flutter/foundation.dart';

import '../domain/medicine.dart';
import '../domain/medicine_repository.dart';

class MedicineViewModel extends ChangeNotifier {
  MedicineViewModel(this._repository) {
    _subscription = _repository.watchAll().listen((items) {
      medicines = items;
      notifyListeners();
    });
  }

  final MedicineRepository _repository;
  late final StreamSubscription<List<Medicine>> _subscription;
  List<Medicine> medicines = const [];

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
