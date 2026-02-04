import 'package:flutter/material.dart';

class WorkoutScreen extends StatelessWidget {
  final String goal;
  final String level;
  final List<String> workoutPlan;

  const WorkoutScreen({
    super.key,
    required this.goal,
    required this.level,
    required this.workoutPlan,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text("Your Workout Plan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Goal: $goal",
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
            Text("Level: $level",
                style: TextStyle(color: Colors.white.withOpacity(0.7))),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: workoutPlan.length,
                itemBuilder: (_, i) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      workoutPlan[i],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
