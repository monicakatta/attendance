import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class DatabaseService {
  static final DatabaseReference _db = FirebaseDatabase.instance.ref();

  static Future<void> saveAttendance({
    required int total,
    required int attended,
    required double percentage,
  }) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    await _db.child("users").child(uid).child("attendance").push().set({
      "total": total,
      "attended": attended,
      "percentage": percentage,
      "timestamp": DateTime.now().toIso8601String(),
    });
  }
}
