import 'dart:convert';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static const _dbName = 'gramasathi.db';
  static const _dbVersion = 1;

  Database? _db;

  Database get db {
    final value = _db;
    if (value == null) {
      throw StateError('Database not initialized. Call init() first.');
    }
    return value;
  }

  Future<void> init() async {
    final databasesPath = await getDatabasesPath();
    final path = p.join(databasesPath, _dbName);
    _db = await openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE settings (
            key TEXT PRIMARY KEY,
            value TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE survey_responses (
            id TEXT PRIMARY KEY,
            created_at INTEGER NOT NULL,
            payload_json TEXT NOT NULL,
            synced INTEGER NOT NULL DEFAULT 0
          )
        ''');

        await db.execute('''
          CREATE TABLE lesson_progress (
            lesson_id TEXT PRIMARY KEY,
            completed INTEGER NOT NULL DEFAULT 0,
            updated_at INTEGER NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE quiz_progress (
            quiz_id TEXT PRIMARY KEY,
            current_index INTEGER NOT NULL DEFAULT 0,
            score INTEGER NOT NULL DEFAULT 0,
            completed INTEGER NOT NULL DEFAULT 0,
            updated_at INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  Future<void> close() async {
    await _db?.close();
    _db = null;
  }

  // Settings
  Future<String?> getSetting(String key) async {
    final rows = await db.query('settings', where: 'key = ?', whereArgs: [key], limit: 1);
    if (rows.isEmpty) return null;
    return rows.first['value'] as String;
  }

  Future<void> setSetting(String key, String value) async {
    await db.insert(
      'settings',
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Survey
  Future<void> insertSurveyResponse({
    required String id,
    required DateTime createdAt,
    required Map<String, dynamic> payload,
    required bool synced,
  }) async {
    await db.insert(
      'survey_responses',
      {
        'id': id,
        'created_at': createdAt.millisecondsSinceEpoch,
        'payload_json': jsonEncode(payload),
        'synced': synced ? 1 : 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getPendingSurveyResponses() async {
    final rows = await db.query('survey_responses', where: 'synced = 0', orderBy: 'created_at ASC');
    return rows
        .map(
          (r) => {
            'id': r['id'],
            'createdAt': DateTime.fromMillisecondsSinceEpoch(r['created_at'] as int),
            'payload': jsonDecode(r['payload_json'] as String) as Map<String, dynamic>,
          },
        )
        .toList();
  }

  Future<void> markSurveyResponseSynced(String id) async {
    await db.update('survey_responses', {'synced': 1}, where: 'id = ?', whereArgs: [id]);
  }

  // Lesson progress
  Future<void> setLessonCompleted(String lessonId, bool completed) async {
    await db.insert(
      'lesson_progress',
      {
        'lesson_id': lessonId,
        'completed': completed ? 1 : 0,
        'updated_at': DateTime.now().millisecondsSinceEpoch,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, bool>> getLessonCompletions() async {
    final rows = await db.query('lesson_progress');
    return {
      for (final r in rows) r['lesson_id'] as String: (r['completed'] as int) == 1,
    };
  }

  // Quiz progress
  Future<void> upsertQuizProgress({
    required String quizId,
    required int currentIndex,
    required int score,
    required bool completed,
  }) async {
    await db.insert(
      'quiz_progress',
      {
        'quiz_id': quizId,
        'current_index': currentIndex,
        'score': score,
        'completed': completed ? 1 : 0,
        'updated_at': DateTime.now().millisecondsSinceEpoch,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, dynamic>?> getQuizProgress(String quizId) async {
    final rows = await db.query('quiz_progress', where: 'quiz_id = ?', whereArgs: [quizId], limit: 1);
    if (rows.isEmpty) return null;
    final r = rows.first;
    return {
      'quizId': r['quiz_id'],
      'currentIndex': r['current_index'],
      'score': r['score'],
      'completed': (r['completed'] as int) == 1,
      'updatedAt': DateTime.fromMillisecondsSinceEpoch(r['updated_at'] as int),
    };
  }
}

