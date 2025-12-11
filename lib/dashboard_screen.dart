
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  // Sample data for the list
  final List<String> courses = [
    'Sistem pakar',
    'Sistem Interaksi',
    'Cloud Computing',
    'Mobile Lanjut',
    'pemrogramman web',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
      ),
      body: ListView.builder(
        itemCount: courses.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            elevation: 4.0,
            child: ListTile(
              leading: Icon(Icons.book, color: Colors.blue),
              title: Text(courses[index]),
              subtitle: Text('Course details here'),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                // In a more complex app, navigate to course details
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Selected: ${courses[index]}')),
                );
              },
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: 0, // Default to Dashboard
        onTap: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, '/profile');
          }
        },
      ),
    );
  }
}