import 'package:flutter/material.dart';
import 'workout_screen.dart';

class GoalScreen extends StatefulWidget {
  const GoalScreen({super.key});

  @override
  State<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends State<GoalScreen> {
  String level = "Beginner";
  final TextEditingController goalController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Train Smarter 💪",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: goalController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Gain muscle, lose fat...",
                hintStyle: TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.white24,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ["Beginner", "Intermediate", "Advanced"].map((e) {
                return ChoiceChip(
                  label: Text(e),
                  selected: level == e,
                  selectedColor: Colors.greenAccent,
                  onSelected: (_) {
                    setState(() => level = e);
                  },
                );
              }).toList(),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => WorkoutScreen(
                        goal: goalController.text,
                        level: level,
                        workoutPlan: const [
                          "Day 1: Full Body",
                          "Day 2: Cardio + Core",
                          "Day 3: Upper Body",
                          "Day 4: Lower Body",
                          "Day 5: Rest",
                        ],
                      ),
                    ),
                  );
                },
                child: const Text("Generate Workout Plan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
