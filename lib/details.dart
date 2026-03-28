// details.dart
import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String title;

  DetailScreen({required this.title});

  String getDescription() {
    if (title == "BMI Check") return "Check your BMI.";
    if (title == "Workout") return "Daily exercise.";
    if (title == "Diet Plan") return "Healthy diet.";
    return "Drink more water.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite, size: 60, color: Colors.teal),
            SizedBox(height: 20),
            Text(title, style: TextStyle(fontSize: 24)),
            SizedBox(height: 10),
            Text(getDescription()),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}