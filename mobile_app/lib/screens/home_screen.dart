import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    if (!context.mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("FitTrack"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome 👋",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              user?.email ?? "No Email",
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),

            Card(
              elevation: 5,
              child: const ListTile(
                leading: Icon(
                  Icons.fitness_center,
                  color: Colors.green,
                  size: 35,
                ),
                title: Text("My Workouts"),
                subtitle: Text("Use the Workout tab below"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              elevation: 5,
              child: const ListTile(
                leading: Icon(
                  Icons.show_chart,
                  color: Colors.blue,
                  size: 35,
                ),
                title: Text("Progress"),
                subtitle: Text("Use the Progress tab below"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              elevation: 5,
              child: const ListTile(
                leading: Icon(
                  Icons.person,
                  color: Colors.orange,
                  size: 35,
                ),
                title: Text("Profile"),
                subtitle: Text("Use the Profile tab below"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
          ],
        ),
      ),
    );
  }
}