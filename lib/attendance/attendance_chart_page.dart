import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:fl_chart/fl_chart.dart';

class AttendanceChartPage extends StatelessWidget {
  const AttendanceChartPage({super.key});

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
        title: const Text("Attendance Chart"),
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
                      "No data available",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              );
            }

            final data = Map<String, dynamic>.from(
              snapshot.data!.snapshot.value as Map,
            );

            final entries = data.entries.toList();

            final spots = <FlSpot>[];

            for (int i = 0; i < entries.length; i++) {
              final value =
                  Map<String, dynamic>.from(entries[i].value);
              spots.add(
                FlSpot(
                  i.toDouble(),
                  double.parse(value['percentage'].toString()),
                ),
              );
            }

            return Center(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.fromLTRB(16, 100, 16, 16),
                child: Card(
                  elevation: 14,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Attendance Trend",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          height: 300,
                          child: LineChart(
                            LineChartData(
                              minY: 0,
                              maxY: 100,
                              gridData: const FlGridData(
                                show: true,
                                horizontalInterval: 25,
                              ),
                              titlesData: const FlTitlesData(
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    interval: 25,
                                  ),
                                ),
                                bottomTitles: AxisTitles(
                                  sideTitles:
                                      SideTitles(showTitles: false),
                                ),
                                topTitles: AxisTitles(
                                  sideTitles:
                                      SideTitles(showTitles: false),
                                ),
                                rightTitles: AxisTitles(
                                  sideTitles:
                                      SideTitles(showTitles: false),
                                ),
                              ),
                              borderData: FlBorderData(
                                show: true,
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              lineBarsData: [
                                LineChartBarData(
                                  spots: spots,
                                  isCurved: true,
                                  barWidth: 3,
                                  dotData: const FlDotData(
                                    show: true,
                                  ),
                                  color: Colors.blueAccent,
                                  belowBarData: BarAreaData(
                                    show: true,
                                    color: Colors.blueAccent
                                        .withOpacity(0.15),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
