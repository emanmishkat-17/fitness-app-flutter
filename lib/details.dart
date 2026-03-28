import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String title;

  DetailScreen({required this.title});

  String getDescription() {
    if (title == "BMI Check") return "Easily check your BMI and monitor your health.";
    if (title == "Workout") return "Track your daily exercises and fitness goals.";
    if (title == "Diet Plan") return "Follow healthy diet plans tailored for you.";
    return "Stay hydrated! Track your daily water intake.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade50, Colors.teal.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite, size: 80, color: Colors.teal.shade700),
            SizedBox(height: 24),
            Text(title,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Text(getDescription(),
                textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                backgroundColor: Colors.teal.shade700,
              ),
              child: Text("Back", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}