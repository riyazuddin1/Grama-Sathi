import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../../database/app_database.dart';
import 'sync_service.dart';

class FirebaseSyncService implements SyncService {
  FirebaseSyncService({required this.db, required this.firebaseEnabled});

  final AppDatabase db;
  final bool firebaseEnabled;

  @override
  Future<int> syncPendingSurveyResponses() async {
    if (!firebaseEnabled) return 0;

    final conn = await Connectivity().checkConnectivity();
    if (conn.contains(ConnectivityResult.none)) return 0;

    final pending = await db.getPendingSurveyResponses();
    if (pending.isEmpty) return 0;

    int synced = 0;
    final firestore = FirebaseFirestore.instance;

    for (final item in pending) {
      final id = item['id'] as String;
      final createdAt = item['createdAt'] as DateTime;
      final payload = item['payload'] as Map<String, dynamic>;

      await firestore.collection('survey_responses').doc(id).set({
        'createdAt': Timestamp.fromDate(createdAt),
        'payload': payload,
      }, SetOptions(merge: true));

      await db.markSurveyResponseSynced(id);
      synced++;
    }
    return synced;
  }
}

