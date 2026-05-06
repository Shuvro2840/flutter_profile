import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Using MediaQuery for responsiveness
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile Image (CircleAvatar)
            const CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage('assets/mypic.jpg'),
            ),
            const SizedBox(height: 15),
            // Name with Bold property
            const Text(
              "Suvra Mazumdar", 
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Computer Science graduate & Future App Developer",
              style: TextStyle(color: Colors.deepPurple, fontSize: 16),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              child: Text(
                " Computer Science graduate specializing in Flutter development, passionate about creating efficient and intuitive mobile solutions",
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            // Information Cards
            infoCard(Icons.location_on, "Location", "Dhaka, Bangladesh", Colors.purple.shade50, screenWidth),
            infoCard(Icons.school, "Education", "BSc in CSE, Green University of Bangladesh", Colors.green.shade50, screenWidth),
            infoCard(Icons.code, "Skills", "Flutter, Dart, Firebase, Git", Colors.blue.shade50, screenWidth),
            
            const SizedBox(height: 20),
            const Text("Connect With Me", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            // Social Media Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                socialIcon(Icons.facebook, "Facebook"),
                const SizedBox(width: 20),
                socialIcon(Icons.code_off, "GitHub"),
                const SizedBox(width: 20),
                socialIcon(Icons.email, "Email"),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Custom Widget for the Information Cards
  Widget infoCard(IconData icon, String title, String subtitle, Color bgColor, double width) {
    return Container(
      width: width * 0.9,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: Colors.white, child: Icon(icon, color: Colors.black)),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text(subtitle),
            ],
          )
        ],
      ),
    );
  }

  // Custom Widget for Social Icons
  Widget socialIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 40, color: Colors.blueAccent),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}