import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/report_event.dart';
import '../models/user_progress.dart';

class ProgressRepository {

  final FirebaseAuth _auth;
  final FirebaseFirestore _db;

  ProgressRepository(this._auth, this._db);

  String? get uid => _auth.currentUser?.uid;

  /// progress document
  DocumentReference<Map<String, dynamic>> _progressDoc(String uid) =>
      _db.collection('users').doc(uid).collection('meta').doc('progress');

  /// events collection
  CollectionReference<Map<String, dynamic>> _eventsCol(String uid) =>
      _db.collection('users').doc(uid).collection('events');

  /// stage summary
  DocumentReference<Map<String, dynamic>> _stageDoc(String uid, String stageId) =>
      _db.collection('users').doc(uid).collection('stages').doc(stageId);

  /// ---------------------------
  /// SAVE USER PROGRESS
  /// ---------------------------

  Future<void> saveProgress(UserProgress p) async {

    final id = uid;
    if (id == null) return;

    await _progressDoc(id).set(
      p.toMap(),
      SetOptions(merge: true),
    );
  }

  /// ---------------------------
  /// LOAD USER PROGRESS
  /// ---------------------------

  Future<UserProgress> loadProgress() async {

    final id = uid;

    if (id == null) {
      return UserProgress.empty();
    }

    final snap = await _progressDoc(id).get();

    if (!snap.exists) {
      return UserProgress.empty();
    }

    final data = snap.data();

    if (data == null) {
      return UserProgress.empty();
    }

    return UserProgress.fromMap(data);
  }

  /// ---------------------------
  /// LOG QUESTION EVENT
  /// ---------------------------

  Future<void> logEvent({

    required String stageId,
    required String questionId,
    required int questionIndex,

    required bool correct,

    required int emotionCode,

    required int beforeDifficulty,
    required int afterDifficulty,

    required int scoreDelta,
    required int scoreTotal,
    required int scorePossible,

  }) async {

    final id = uid;

    if (id == null) return;

    await _eventsCol(id).add({

      'stageId': stageId,
      'questionId': questionId,
      'questionIndex': questionIndex,

      'correct': correct,

      'emotionCode': emotionCode,

      'beforeDifficulty': beforeDifficulty,
      'afterDifficulty': afterDifficulty,

      'scoreDelta': scoreDelta,
      'scoreTotal': scoreTotal,
      'scorePossible': scorePossible,

      'createdAt': FieldValue.serverTimestamp(),

    });
  }

  /// ---------------------------
  /// LOAD RECENT EVENTS
  /// ---------------------------

  Future<List<ReportEvent>> loadRecentEvents({int limit = 200}) async {

    final id = uid;

    if (id == null) return [];

    final q = await _eventsCol(id)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .get();

    return q.docs.map((d) {

      final m = d.data();

      final raw = m['createdAt'];

      if (raw is Timestamp) {
        m['createdAt'] = raw.toDate();
      }

      return ReportEvent.fromMap(d.id, m);

    }).toList();
  }

  /// ---------------------------
  /// SAVE STAGE COMPLETION
  /// ---------------------------

  Future<void> saveStageCompletion({

    required String stageId,
    required int stageScore,
    required int stagePossible,
    required int stars,

  }) async {

    final id = uid;

    if (id == null) return;

    await _stageDoc(id, stageId).set({

      'stageScore': stageScore,
      'stagePossible': stagePossible,

      'stars': stars,

      'completedAt': FieldValue.serverTimestamp(),

    }, SetOptions(merge: true));
  }

  /// ---------------------------
  /// LOAD STAGE SUMMARY
  /// ---------------------------

  Future<Map<String, dynamic>> loadStagesSummary() async {

    final id = uid;

    if (id == null) return {};

    final q = await _db
        .collection('users')
        .doc(id)
        .collection('stages')
        .get();

    final out = <String, dynamic>{};

    for (final d in q.docs) {
      out[d.id] = d.data();
    }

    return out;
  }
  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      _db.collection('users').doc(uid);

  Future<void> upsertProfile({
    required String uid,
    required String name,
   // required String email,
  }) async {
    final ref = _userDoc(uid);
    final snap = await ref.get();

    if (snap.exists) {
      await ref.set({
        'name': name,
       // 'email': email,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } else {
      await ref.set({
        'name': name,
       // 'email': email,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }
  }
}