import 'package:flutter/material.dart';

void main() {
  runApp(const OnlineCourseApp());
}

class OnlineCourseApp extends StatelessWidget {
  const OnlineCourseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Online Course App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CourseHomePage(),
    );
  }
}

class CourseHomePage extends StatelessWidget {
  const CourseHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Online Courses"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search for courses",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Categories (Horizontal List)
            const Text("Categories", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  categoryChip("Programming"),
                  categoryChip("Design"),
                  categoryChip("Business"),
                  categoryChip("AI & ML"),
                  categoryChip("Marketing"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Featured Courses (Grid)
            const Text("Featured Courses", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
              Expanded(
  child: GridView.count(
    crossAxisCount: 2,
    mainAxisSpacing: 12,
    crossAxisSpacing: 12,
    childAspectRatio: 2.6, // ✅ smaller height
    children: [
      courseCard("Flutter Development", "assets/flutter.png"),
      courseCard("UI/UX Design", "assets/design.png"),
      courseCard("Machine Learning", "assets/ml.png"),
      courseCard("Business Strategy", "assets/business.png"),
    ],
  ),
),

          ],
        ),
      ),
    );
  }

  // 🔹 Category Chip Widget
  Widget categoryChip(String text) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Chip(
        label: Text(text),
        backgroundColor: Colors.blue.shade100,
      ),
    );
  }

  // 🔹 Course Card Widget
  Widget courseCard(String title, String imagePath) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child: Image.asset(imagePath, fit: BoxFit.cover)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
