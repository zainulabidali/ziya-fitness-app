import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../models/activity.dart';
import '../widgets/activity_item.dart';

class ActivityLogScreen extends StatefulWidget {
  const ActivityLogScreen({super.key});

  @override
  State<ActivityLogScreen> createState() => _ActivityLogScreenState();
}

class _ActivityLogScreenState extends State<ActivityLogScreen> {
  final _formKey = GlobalKey<FormState>();
  String _type = "Running";
  int _duration = 30;
  int _calories = 200;

  void _addActivity(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      // Add the activity to the provider
      Provider.of<FitnessProvider>(context, listen: false).addActivity(
        Activity(type: _type, duration: _duration, calories: _calories),
      );
      Navigator.pop(context); // Close the dialog after adding the activity
    }
  }

  void _showAddDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Add Workout"),
        content: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Dropdown for activity type
              DropdownButtonFormField<String>(
                value: _type,
                items: ["Running", "Walking", "Yoga", "Gym"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _type = val ?? "Running"),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Please select an activity type';
                  }
                  return null;
                },
              ),
              // Duration input field
              TextFormField(
                decoration: const InputDecoration(labelText: "Duration (min)"),
                keyboardType: TextInputType.number,
                initialValue: _duration.toString(),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Please enter duration';
                  }
                  return null;
                },
                onChanged: (val) {
                  setState(() {
                    _duration = int.tryParse(val) ?? 30;
                  });
                },
              ),
              // Calories input field
              TextFormField(
                decoration: const InputDecoration(labelText: "Calories"),
                keyboardType: TextInputType.number,
                initialValue: _calories.toString(),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Please enter calories';
                  }
                  return null;
                },
                onChanged: (val) {
                  setState(() {
                    _calories = int.tryParse(val) ?? 200;
                  });
                },
              ),
            ],
          ),
        ),
        actions: [
          // Cancel button
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          // Add button
          ElevatedButton(
            onPressed: () => _addActivity(context),
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final fitnessData = Provider.of<FitnessProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 21, 22, 23),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () {}, // Make sure the back button works
        ),
        title: const Text(
          "Activity Log",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: fitnessData.activities.length,
        itemBuilder: (ctx, i) => ActivityItem(fitnessData.activities[i]),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 19, 19, 19),
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
