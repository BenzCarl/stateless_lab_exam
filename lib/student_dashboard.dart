// lib/student_dashboard.dart
import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // prints to console when logout is tapped
              print('Logout clicked');
            },
          ),
        ],
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile header
              Row(
                children: [
                  const CircleAvatar(
                    radius: 36,
                    backgroundImage: NetworkImage('assets/benzcarl.jpg'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Benz Carl C. Vale',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'ID: 545823',
                          style: TextStyle(fontSize: 13, color: Colors.black87),
                        ),
                        Text(
                          'BSIT 3RD YEAR',
                          style: TextStyle(fontSize: 13, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Student information card (email, phone, address)
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Column(
                    children: const [
                      ListTile(
                        leading: Icon(Icons.email_outlined),
                        title: Text('b.vale.545823@umindanao.edu.ph'),
                      ),
                      Divider(height: 1),
                      ListTile(
                        leading: Icon(Icons.phone_outlined),
                        title: Text('+63 949 120 5377'),
                      ),
                      Divider(height: 1),
                      ListTile(
                        leading: Icon(Icons.home_outlined),
                        title: Text(
                          'Barangay 1-A Bolton Extension, Davao City, Philippines',
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Subjects header
              const Text(
                'Subjects',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // Subject cards (at least 3)
              subjectCard(
                title: 'Mobile App Development',
                instructor: 'Mr. Velez',
                schedule: 'Mon/Fri 01:30 - 03:30 PM',
              ),
              subjectCard(
                title: 'IT 14',
                instructor: 'Mrs. Barbosa',
                schedule: 'Mon/Fri 03:30 - 05:30 PM',
              ),
              subjectCard(
                title: 'IT 12',
                instructor: 'Mr. Latina',
                schedule: 'Mon/Fri 05:30 - 07:30 PM',
              ),

              // give some bottom space so FAB doesn't cover content
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

      // FAB bottom-right with "+" icon
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Add Subject Clicked!');
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  // helper widget to build each subject card
  Widget subjectCard({
    required String title,
    required String instructor,
    required String schedule,
  }) {
    return Card(
      margin: const EdgeInsets.only(top: 8, bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text('Instructor: $instructor'),
            const SizedBox(height: 4),
            Text('Schedule: $schedule'),
          ],
        ),
      ),
    );
  }
}
