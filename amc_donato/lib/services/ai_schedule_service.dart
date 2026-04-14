import 'package:flutter/material.dart';

class AiScheduleService extends ChangeNotifier {
  List<String> _recommendations = [
    'Reschedule meeting to 2PM for better productivity',
    'Prioritize high-energy tasks in the morning',
    'Take a 15-min break after 90 mins focused work',
    'Block time for deep work sessions',
    'Review completed tasks at end of day',
  ];

  List<String> get recommendations => _recommendations;

  Future<void> generateRecommendations() async {
    // Simulate AI call
    await Future.delayed(const Duration(seconds: 1));
    // Update recommendations based on schedule (placeholder)
    notifyListeners();
  }

  String getDailyInsight() {
    return 'AI suggests focusing on 3 key tasks today for optimal performance.';
  }
}
