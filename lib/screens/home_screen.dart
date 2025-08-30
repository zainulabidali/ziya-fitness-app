import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fitnessData = Provider.of<FitnessProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 21, 22, 23),
        elevation: 0,
        title: const Text(
          "Home",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Daily summary",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Cards
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                                        Icon(Icons.directions_walk, size: 40, color: const Color.fromARGB(255, 23, 23, 24)),
                  const SizedBox(width: 16),
                  Column(
                    children: [
                     Text("Steps", style: TextStyle(fontSize: 16)),
                      Text(
                        "${fitnessData.steps}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.local_fire_department, size: 40, color: const Color.fromARGB(255, 27, 26, 26)),
                  const SizedBox(width: 16),
                  Column(
                    children: [
                      const Text("Calories", style: TextStyle(fontSize: 16)),
                        Text(
                    "${fitnessData.calories}",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                    ],
                  ),
                
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,

                children: [
                  Icon(Icons.bedtime, size: 40, color: const Color.fromARGB(255, 25, 24, 24)),
                  const SizedBox(width: 16),
                  Column(
                    children: [
                      const Text("Sleep", style: TextStyle(fontSize: 16)),
                       Text(
                    "${fitnessData.sleepHours} hrs",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                    ],
                  ),
                 
                ],
              ),
            ),

            const SizedBox(height: 20),
           
          ],
        ),
      ),
    );
  }
}
