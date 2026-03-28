import 'package:flutter/material.dart';
import 'details.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildCard(String title, IconData icon, Color startColor, Color endColor, String emoji, BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Bounce effect
        _controller.forward(from: 0);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailScreen(title: title)),
        );
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          double scale = 1 + (_controller.value * 0.05); // slight pulse
          return Transform.scale(
            scale: scale,
            child: Container(
              width: 180,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [startColor, endColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: endColor.withOpacity(0.6),
                    blurRadius: 12,
                    offset: Offset(4, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.white.withOpacity(0.3), Colors.white.withOpacity(0.1)],
                      ),
                    ),
                    child: Icon(icon, size: 50, color: Colors.white),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "$emoji $title",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      shadows: [Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2))],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(vertical: 40),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade700, Colors.teal.shade900],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Welcome Back",
                style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 6),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Let's smash your fitness goals today! 💪",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ),
            SizedBox(height: 20),

            // Horizontal swipe cards
            Expanded(
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                children: [
                  buildCard("BMI Check", Icons.monitor_weight, Colors.green.shade400, Colors.green.shade700, "⚖️", context),
                  SizedBox(width: 16),
                  buildCard("Workout", Icons.fitness_center, Colors.orange.shade400, Colors.orange.shade700, "🏋️", context),
                  SizedBox(width: 16),
                  buildCard("Diet Plan", Icons.restaurant, Colors.red.shade400, Colors.red.shade700, "🥗", context),
                  SizedBox(width: 16),
                  buildCard("Water Intake", Icons.water_drop, Colors.blue.shade400, Colors.blue.shade700, "💧", context),
                  SizedBox(width: 16),
                  buildCard("Sleep Tracker", Icons.bedtime, Colors.purple.shade400, Colors.purple.shade700, "🛌", context),
                  SizedBox(width: 16),
                  buildCard("Steps Count", Icons.directions_walk, Colors.yellow.shade600, Colors.yellow.shade800, "👟", context),
                  SizedBox(width: 16),
                  buildCard("Calories Burned", Icons.local_fire_department, Colors.red.shade300, Colors.red.shade600, "🔥", context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}