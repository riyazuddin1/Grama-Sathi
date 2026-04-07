import 'dart:async';

import 'package:flutter/foundation.dart';

import '../database/app_database.dart';
import '../services/sync/sync_service.dart';

class SyncProvider extends ChangeNotifier {
  SyncProvider({
    required this.sync,
    required this.db,
    required this.firebaseEnabled,
  });

  final SyncService sync;
  final AppDatabase db;
  final bool firebaseEnabled;
  bool get isFirebaseEnabled => firebaseEnabled;

  Timer? _timer;
  bool _busy = false;
  int _lastSyncedCount = 0;
  String? _error;

  bool get busy => _busy;
  int get lastSyncedCount => _lastSyncedCount;
  String? get error => _error;

  void startAutoSync() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 20), (_) {
      // Best-effort background sync, no UI disruption.
      syncNow(silent: true);
    });
  }

  Future<void> syncNow({bool silent = false}) async {
    if (!firebaseEnabled) return;
    if (_busy) return;
    _busy = true;
    if (!silent) {
      _error = null;
      notifyListeners();
    }
    try {
      _lastSyncedCount = await sync.syncPendingSurveyResponses();
    } catch (e) {
      _error = e.toString();
    } finally {
      _busy = false;
      if (!silent) notifyListeners();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

