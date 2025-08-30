import 'package:flutter/material.dart';
import '../models/activity.dart';

class ActivityItem extends StatelessWidget {
  final Activity activity;

  const ActivityItem(this.activity, {super.key});

  // Method to return an icon based on the activity type
  IconData _getActivityIcon(String activityType) {
    switch (activityType.toLowerCase()) {
      case 'running':
        return Icons.directions_run;
      case 'swimming':
        return Icons.pool;
      case 'cycling':
        return Icons.directions_bike;
      case 'walking':
        return Icons.directions_walk;
      default:
        return Icons.fitness_center; // Default icon for other activities
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Past Activities",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: Icon(
              _getActivityIcon(activity.type),
            ),
            title: Text(activity.type),
            subtitle: Text("${activity.duration} min"),
            trailing: Column(
              children: [
                Text("${activity.calories} kcal"),
                Text(
                  "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
