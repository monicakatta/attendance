import 'package:flutter/material.dart';

import 'attendance_logic.dart';
import '../services/database_service.dart';
import 'attendance_dashboard_page.dart';

class AttendanceResultPage extends StatelessWidget {
  final int total;
  final int attended;

  const AttendanceResultPage({
    super.key,
    required this.total,
    required this.attended,
  });

  @override
  Widget build(BuildContext context) {
    final double percentage =
        AttendanceLogic.calculatePercentage(attended, total);

    final bool isShortage = percentage < 75;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance Result"),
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
                    /// Percentage
                    Text(
                      "${percentage.toStringAsFixed(2)}%",
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: isShortage
                            ? Colors.redAccent
                            : Colors.green,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Attendance",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// Message
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isShortage
                            ? Colors.red.shade50
                            : Colors.green.shade50,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        isShortage
                            ? "Attend ${AttendanceLogic.classesToAttend(attended, total)} more classes to reach 75%"
                            : "You can skip ${AttendanceLogic.classesCanSkip(attended, total)} classes",
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// FLOATING SAVE BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: Material(
                        elevation: 8,
                        shadowColor: Colors.black45,
                        borderRadius: BorderRadius.circular(30),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30),
                          onTap: () async {
                            await DatabaseService.saveAttendance(
                              total: total,
                              attended: attended,
                              percentage: percentage,
                            );

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Attendance saved successfully"),
                              ),
                            );
                          },
                          child: Container(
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
                            alignment: Alignment.center,
                            child: const Text(
                              "Save Attendance",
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

                    const SizedBox(height: 16),

                    /// FLOATING OUTLINED DASHBOARD BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.dashboard),
                        label: const Text("View Dashboard"),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(30),
                          ),
                          side: const BorderSide(
                            color: Color(0xFF667EEA),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AttendanceDashboardPage(
                                percentage: percentage,
                              ),
                            ),
                          );
                        },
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
