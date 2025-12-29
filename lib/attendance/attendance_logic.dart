class AttendanceLogic {
  static double calculatePercentage(
      int attended, int total) {
    return (attended / total) * 100;
  }

  // Case 1: Attendance < 75%
  static int classesToAttend(
      int attended, int total) {
    int x = 0;
    while (((attended + x) / (total + x)) * 100 < 75) {
      x++;
    }
    return x;
  }

  // Case 2: Attendance >= 75%
  static int classesCanSkip(
      int attended, int total) {
    int x = 0;
    while (((attended) / (total + x)) * 100 >= 75) {
      x++;
    }
    return x - 1;
  }
}
