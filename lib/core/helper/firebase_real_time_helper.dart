import 'package:firebase_database/firebase_database.dart';

class FirebaseRealTimeHelper {
  void saveTrainerLocation(
    int userId,
    double latitude,
    double longitude,
    bool isActiveByAdmin,
  ) async {
    final databaseRef = FirebaseDatabase.instance.ref();

    await databaseRef.child('locations/trainer_$userId').set({
      'latitude': latitude,
      'longitude': longitude,
      'isActiveByAdmin': isActiveByAdmin,
      'timestamp': ServerValue.timestamp,
    });
  }

  Future<bool> checkIfTrainerLocationExists(int userId) async {
    final databaseRef = FirebaseDatabase.instance.ref();
    final snapshot = await databaseRef.child('locations/trainer_$userId').get();
    return snapshot.exists;
  }

  void updateTrainerLocationParameter(
    int userId, {
    bool? isActiveByAdmin,
    double? latitude,
    double? longitude,
  }) async {
    final databaseRef = FirebaseDatabase.instance.ref();
    final updates = <String, dynamic>{};

    if (isActiveByAdmin != null) updates['isActiveByAdmin'] = isActiveByAdmin;
    if (isActiveByAdmin != null) updates['latitude'] = latitude;
    if (isActiveByAdmin != null) updates['longitude'] = longitude;

    updates['timestamp'] = ServerValue.timestamp;

    if (updates.isNotEmpty) {
      await databaseRef.child('locations/trainer_$userId').update(updates);
    }
  }

  void saveDriverLocation(int driverId, double latitude, double longitude,
      {bool? isActiveByAdmin}) async {
    final databaseRef = FirebaseDatabase.instance.ref();

    await databaseRef.child('locations/driver_$driverId').set({
      'latitude': latitude,
      'longitude': longitude,
      'isActiveByAdmin': isActiveByAdmin,
      'timestamp': ServerValue.timestamp,
    }).catchError((error) {
      print('Error saving driver location: $error');
    });
  }

  void updateDriverLocationParameter(
    int userId, {
    bool? isActiveByAdmin,
    double? latitude,
    double? longitude,
  }) async {
    final databaseRef = FirebaseDatabase.instance.ref();
    final updates = <String, dynamic>{};

    if (isActiveByAdmin != null) updates['isActiveByAdmin'] = isActiveByAdmin;
    if (isActiveByAdmin != null) updates['latitude'] = latitude;
    if (isActiveByAdmin != null) updates['longitude'] = longitude;

    updates['timestamp'] = ServerValue.timestamp;

    if (updates.isNotEmpty) {
      await databaseRef.child('locations/driver_$userId').update(updates);
    }
  }
}
