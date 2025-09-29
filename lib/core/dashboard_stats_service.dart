import 'dart:math';

class DashboardStatsService {
  static final DashboardStatsService _instance = DashboardStatsService._internal();
  factory DashboardStatsService() => _instance;
  DashboardStatsService._internal();

  // Simulated data for dashboard statistics
  int get totalMessages => _random.nextInt(200) + 50;
  int get successfulMessages => _random.nextInt(150) + 40;
  int get readMessages => _random.nextInt(100) + 30;
  int get failedMessages => _random.nextInt(20) + 5;
  int get pendingMessages => _random.nextInt(30) + 10;
  double get responseRate => (_random.nextDouble() * 40) + 60; // 60-100%
  int get ordersToday => _random.nextInt(30) + 5;
  int get revenueToday => _random.nextInt(5000000) + 1000000; // 1-6 million

  final Random _random = Random();

  List<int> getWeeklyData() {
    return List.generate(7, (index) => _random.nextInt(100) + 20);
  }

  Map<String, dynamic> getStatsSummary() {
    return {
      'totalMessages': totalMessages,
      'successfulMessages': successfulMessages,
      'readMessages': readMessages,
      'failedMessages': failedMessages,
      'pendingMessages': pendingMessages,
      'responseRate': responseRate.toStringAsFixed(1),
      'ordersToday': ordersToday,
      'revenueToday': revenueToday,
    };
  }

  // Method to simulate data refresh
  Future<void> refreshStats() async {
    // In a real app, this would fetch data from an API
    await Future.delayed(const Duration(seconds: 1));
  }
}