import 'package:flutter/material.dart';

// class dashboard extends StatefulWidget {
//   const dashboard({super.key});
//
//   @override
//   State<dashboard> createState() => _dashboardState();
// }
//
// class _dashboardState extends State<dashboard> {
//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MediBox Dashboard'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hello 👋",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("Here’s a quick overview of your health today."),
            const SizedBox(height: 20),

            // Box 1 - Medicine Reminder
            dashboardCard(
              icon: Icons.medication,
              title: 'Today\'s Medicine',
              subtitle: '2 scheduled',
              onTap: () {
                // Navigate to medicine screen
              },
            ),

            const SizedBox(height: 16),

            // Box 2 - Medical Reports
            dashboardCard(
              icon: Icons.file_present,
              title: 'Medical Reports',
              subtitle: 'Last upload: 5 days ago',
              onTap: () {
                // Navigate to report screen
              },
            ),

            const SizedBox(height: 16),

            // Box 3 - Mood Log
            dashboardCard(
              icon: Icons.mood,
              title: 'Mood Journal',
              subtitle: 'Feeling: Happy 😊',
              onTap: () {
                // Navigate to journal screen
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(icon, size: 36, color: Colors.teal),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.grey)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
