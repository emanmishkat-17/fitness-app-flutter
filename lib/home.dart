// home.dart
import 'package:flutter/material.dart';
import 'details.dart';

class HomeScreen extends StatelessWidget {
  Widget buildCard(String title, IconData icon, Color color, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailScreen(title: title)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(0.7), color],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: Colors.white),
            SizedBox(height: 8),
            Text(title, style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade300, Colors.teal.shade900],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 50),
            Text("Fitness App 💪", style: TextStyle(fontSize: 28, color: Colors.white)),
            SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.5,
                children: [
                  buildCard("BMI Check", Icons.monitor_weight, Colors.green, context),
                  buildCard("Workout", Icons.fitness_center, Colors.orange, context),
                  buildCard("Diet Plan", Icons.restaurant, Colors.red, context),
                  buildCard("Water Intake", Icons.water_drop, Colors.blue, context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
