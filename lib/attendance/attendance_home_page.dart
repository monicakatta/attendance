import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'attendance_result_page.dart';
import 'attendance_history_page.dart';
import '../auth/login_page.dart';

class AttendanceHomePage extends StatefulWidget {
  const AttendanceHomePage({super.key});

  @override
  State<AttendanceHomePage> createState() =>
      _AttendanceHomePageState();
}

class _AttendanceHomePageState
    extends State<AttendanceHomePage> {
  final totalController = TextEditingController();
  final attendedController = TextEditingController();

  void calculate() {
    if (totalController.text.isEmpty ||
        attendedController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("All fields are required")),
      );
      return;
    }

    int total = int.parse(totalController.text);
    int attended = int.parse(attendedController.text);

    if (attended > total) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text("Attended classes cannot exceed total"),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AttendanceResultPage(
          total: total,
          attended: attended,
        ),
      ),
    );
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ),
      (route) => false,
    );
  }

  @override
  void dispose() {
    totalController.dispose();
    attendedController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance Calculator"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const AttendanceHistoryPage(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: logout,
          ),
        ],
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
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 14,
              shadowColor: Colors.black26,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              child: Padding(
                padding: const EdgeInsets.all(26),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Enter Attendance",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Calculate your attendance percentage",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 30),

                    /// Total Classes
                    TextField(
                      controller: totalController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Total Classes",
                        prefixIcon:
                            const Icon(Icons.calendar_today),
                        filled: true,
                        fillColor: const Color.fromARGB(255, 221, 217, 217),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    /// Attended Classes
                    TextField(
                      controller: attendedController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Attended Classes",
                        prefixIcon:
                            const Icon(Icons.check_circle_outline),
                        filled: true,
                        fillColor: const Color.fromARGB(255, 223, 221, 221),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    /// FLOATING CALCULATE BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: Material(
                        elevation: 8,
                        shadowColor: Colors.black45,
                        borderRadius:
                            BorderRadius.circular(30),
                        child: InkWell(
                          borderRadius:
                              BorderRadius.circular(30),
                          onTap: calculate,
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              gradient:
                                  const LinearGradient(
                                colors: [
                                  Color(0xFF667EEA),
                                  Color(0xFF764BA2),
                                ],
                              ),
                              borderRadius:
                                  BorderRadius.circular(30),
                            ),
                            child: const Text(
                              "Calculate",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
