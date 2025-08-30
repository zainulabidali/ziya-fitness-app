import 'package:flutter/material.dart';
import '../models/activity.dart';

class FitnessProvider with ChangeNotifier {
  int steps = 7500;
  int calories = 450;
  double sleepHours = 7.5;

  final List<Activity> _activities = [
    Activity(type: "Running", duration: 30, calories: 300),
    Activity(type: "Walking", duration: 45, calories: 250),
  ];

  List<Activity> get activities => [..._activities];

  void addActivity(Activity activity) {
    _activities.add(activity);
    calories += activity.calories;
    notifyListeners();
  }
}
