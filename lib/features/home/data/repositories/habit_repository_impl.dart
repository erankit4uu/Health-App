import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import '../../domain/entities/habit_log.dart';
import '../datasource/habit_local_data_source.dart';
import '../models/habit_model.dart';

class HabitRepositoryImpl {
  final FirebaseFirestore firestore;
  final HabitLocalDataSource localDataSource;
  final Connectivity connectivity;
  final FirebaseAuth auth;

  HabitRepositoryImpl({
    required this.firestore,
    required this.localDataSource,
    required this.connectivity,
    required this.auth
  });

  Stream<List<HabitLog>> getHabits() async* {
    // 1. Yield cached data from Hive immediately
    final localLogs = localDataSource.getLastHabits();
    yield localLogs;

    // 2. Check connectivity
    final status = await connectivity.checkConnectivity();
    if (status != ConnectivityResult.none) {
      // 3. Listen to Firestore and update local cache when data changes
      yield* firestore
          .collection('users')
          .doc(auth.currentUser?.uid)
          .collection('logs')
          .orderBy('date', descending: true)
          .snapshots()
          .map((snapshot) {
        final remoteLogs = snapshot.docs.map((doc) {
          final model = HabitLog.fromJson(doc.data(), doc.id);
          localDataSource.cacheHabit(model); // Sync to Hive
          return model;
        }).toList();
        return remoteLogs;
      });
    }
  }

  Future<void> updateHabit(HabitLog log) async {
    final model = HabitLog.fromEntity(log);

    // Always update local first for instant UI response
    await localDataSource.cacheHabit(model);

    // 3. Attempt Remote Sync
    _attemptSync();

  }

  void _attemptSync() async{
    final status = await connectivity.checkConnectivity();
    if (status == ConnectivityResult.none) return;

    // Fetch all unsynced items from Hive
    final unsynced = localDataSource.getLastHabits().where((h) => !h.isSynced).toList();

    for (var habit in unsynced) {
      try {
        final docRef = firestore.collection('users').doc(auth.currentUser?.uid);

        if (habit.id.isEmpty || habit.id.startsWith('temp_')) {
          await docRef.collection('logs').add(habit.toJson());
        } else {
          await docRef.collection("logs").doc(habit.id).update(habit.toJson());
        }

        // Mark as synced locally once Firestore confirms
        await localDataSource.cacheHabit(HabitLog.fromEntity(habit, isSynced: true));
      } catch (e) {
        debugPrint("Sync failed for ${habit.id}: $e");
      }
    }
  }
}