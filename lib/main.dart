import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Radio Button App',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String selectedSemester = "Semester 1";
  String selectedLearning = "Online";
  String selectedClass = "Regular";

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text("Course Selection"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Student Learning App",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Choose your learning preferences",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // SEMESTER
            const Text(
              "Choose Semester",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            buildRadioTile(
              title: "Semester 1",
              value: "Semester 1",
              groupValue: selectedSemester,
              onChanged: (value) {
                setState(() {
                  selectedSemester = value!;
                });
              },
            ),

            buildRadioTile(
              title: "Semester 2",
              value: "Semester 2",
              groupValue: selectedSemester,
              onChanged: (value) {
                setState(() {
                  selectedSemester = value!;
                });
              },
            ),

            buildRadioTile(
              title: "Semester 3",
              value: "Semester 3",
              groupValue: selectedSemester,
              onChanged: (value) {
                setState(() {
                  selectedSemester = value!;
                });
              },
            ),

            const SizedBox(height: 25),

            // LEARNING METHOD
            const Text(
              "Learning Method",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            buildRadioTile(
              title: "Online",
              value: "Online",
              groupValue: selectedLearning,
              onChanged: (value) {
                setState(() {
                  selectedLearning = value!;
                });
              },
            ),

            buildRadioTile(
              title: "Offline",
              value: "Offline",
              groupValue: selectedLearning,
              onChanged: (value) {
                setState(() {
                  selectedLearning = value!;
                });
              },
            ),

            const SizedBox(height: 25),

            // CLASS TYPE
            const Text(
              "Class Type",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            buildRadioTile(
              title: "Regular",
              value: "Regular",
              groupValue: selectedClass,
              onChanged: (value) {
                setState(() {
                  selectedClass = value!;
                });
              },
            ),

            buildRadioTile(
              title: "Executive",
              value: "Executive",
              groupValue: selectedClass,
              onChanged: (value) {
                setState(() {
                  selectedClass = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            // RESULT
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Selection Result",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Semester : $selectedSemester",
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Method : $selectedLearning",
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Class : $selectedClass",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRadioTile({
    required String title,
    required String value,
    required String groupValue,
    required Function(String?) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: RadioListTile<String>(
        title: Text(title),
        value: value,
        groupValue: groupValue,
        activeColor: Colors.blue,
        onChanged: onChanged,
      ),
    );
  }
}