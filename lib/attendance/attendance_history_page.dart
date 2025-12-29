import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class AttendanceHistoryPage extends StatelessWidget {
  const AttendanceHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final ref = FirebaseDatabase.instance
        .ref()
        .child("users")
        .child(uid)
        .child("attendance");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance History"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder(
          stream: ref.onValue,
          builder: (context, snapshot) {
            if (!snapshot.hasData ||
                snapshot.data!.snapshot.value == null) {
              return const Center(
                child: Card(
                  elevation: 8,
                  margin: EdgeInsets.all(24),
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      "No attendance data found",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              );
            }

            final data = Map<String, dynamic>.from(
              snapshot.data!.snapshot.value as Map,
            );

            final entries = data.entries.toList().reversed.toList();

            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final value = Map<String, dynamic>.from(
                  entries[index].value,
                );

                final double percentage =
                    (value['percentage'] as num).toDouble();

                return Card(
                  elevation: 10,
                  shadowColor: Colors.black26,
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    leading: CircleAvatar(
                      radius: 24,
                      backgroundColor: percentage < 75
                          ? Colors.red.shade100
                          : Colors.green.shade100,
                      child: Text(
                        "${percentage.toStringAsFixed(0)}%",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: percentage < 75
                              ? Colors.red
                              : Colors.green,
                        ),
                      ),
                    ),
                    title: const Text(
                      "Attendance Record",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      "Attended: ${value['attended']} / ${value['total']}",
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
