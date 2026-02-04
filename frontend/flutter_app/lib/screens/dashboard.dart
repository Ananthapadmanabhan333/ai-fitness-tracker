import 'package:flutter/material.dart';
import 'goal.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              const Text(
                "Summary",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "AI Fitness Tracker · Today",
                style: TextStyle(color: Colors.white54),
              ),

              const SizedBox(height: 28),

              // ACTIVITY RINGS
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ring(0.75, Colors.redAccent, "Move"),
                    const SizedBox(width: 14),
                    _ring(0.6, Colors.greenAccent, "Train"),
                    const SizedBox(width: 14),
                    _ring(0.4, Colors.cyanAccent, "Recover"),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // AI INSIGHT CARD
              _aiInsightCard(),

              const SizedBox(height: 20),

              // PERFORMANCE STATS
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  _StatCard(title: "Calories", value: "403 kcal"),
                  _StatCard(title: "Steps", value: "5,329"),
                  _StatCard(title: "Workout Time", value: "42 min"),
                  _StatCard(title: "Heart Score", value: "82%"),
                ],
              ),

              const SizedBox(height: 20),

              // TREND CARD
              _trendCard(),

              const SizedBox(height: 24),

              // CTA
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const GoalScreen()),
                    );
                  },
                  child: const Text(
                    "Train Smarter 💪",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // RING WIDGET
  static Widget _ring(double value, Color color, String label) {
    return Column(
      children: [
        SizedBox(
          width: 90,
          height: 90,
          child: CircularProgressIndicator(
            value: value,
            strokeWidth: 10,
            backgroundColor: Colors.grey.shade800,
            color: color,
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }

  // AI INSIGHT
  static Widget _aiInsightCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.02),
          ],
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.smart_toy, color: Colors.greenAccent, size: 32),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              "AI Coach Insight:\nYou're 18% below your weekly activity goal. "
              "A light cardio or mobility session is recommended today.",
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TREND CARD
  static Widget _trendCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Weekly Performance",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Consistency: ↑ Improving\nRecovery: Moderate\nInjury Risk: Low",
            style: TextStyle(color: Colors.white.withOpacity(0.7), height: 1.5),
          ),
        ],
      ),
    );
  }
}

// STAT CARD
class _StatCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              )),
          const SizedBox(height: 6),
          Text(title,
              style: TextStyle(color: Colors.white.withOpacity(0.6))),
        ],
      ),
    );
  }
}
