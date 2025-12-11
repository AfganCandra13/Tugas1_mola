
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  // Sample biodata (replace with actual student data in a real app)
  final String nama = 'Afgan Candra Putra Nuraya';
  final String npm = '2317051068';
  final String email = '@afgan.example.com';
  final String jurusan = 'Ilmu Komputer';
  final String semester = 'Semester 5';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage('https://via.placeholder.com/150'), // Placeholder image
              ),
            ),
            SizedBox(height: 24.0),
            Text('Name: $nama', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8.0),
            Text('Student ID: $npm', style: TextStyle(fontSize: 16)),
            SizedBox(height: 8.0),
            Text('Email: $email', style: TextStyle(fontSize: 16)),
            SizedBox(height: 8.0),
            Text('Major: $jurusan', style: TextStyle(fontSize: 16)),
            SizedBox(height: 8.0),
            Text('Year: $semester', style: TextStyle(fontSize: 16)),
          ],
        ),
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
        currentIndex: 1, // Default to Profile
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamed(context, '/dashboard');
          }
        },
      ),
    );
  }
}