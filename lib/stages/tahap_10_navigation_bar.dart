import 'package:flutter/material.dart';
import '../core/student_identity.dart';
import '../data/course_data.dart';

class Tahap10NavigationBarPage extends StatefulWidget {
  const Tahap10NavigationBarPage({super.key});

  @override
  State<Tahap10NavigationBarPage> createState() =>
      _Tahap10NavigationBarPageState();
}

class _Tahap10NavigationBarPageState extends State<Tahap10NavigationBarPage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomeTab(context),
      _buildCoursesTab(),
      _buildProfileTab(context),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 10 - NavigationBar'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: const Padding(
            padding: EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selamat Datang,',
                  style: TextStyle(fontSize: 13),
                ),
                SizedBox(height: 4),
                Text(
                  studentName,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text('NIM: $studentId • $studentProgram'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.school, color: Color(0xFF1565C0)),
            title: const Text('Total Course Tersedia'),
            trailing: Text(
              '${initialCourses.length}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const Card(
          child: ListTile(
            leading: Icon(Icons.navigation, color: Colors.teal),
            title: Text('Pola Navigasi Utama'),
            subtitle: Text('Gunakan NavigationBar untuk tab top-level'),
          ),
        ),
      ],
    );
  }

  Widget _buildCoursesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: initialCourses.length,
      itemBuilder: (context, index) {
        final course = initialCourses[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            title: Text(course['title'] as String),
            subtitle: Text('${course['code']} • ${course['credits']} SKS'),
            trailing: Chip(label: Text(course['status'] as String)),
          ),
        );
      },
    );
  }

  Widget _buildProfileTab(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 40),
            ),
            const SizedBox(height: 12),
            const Text(
              studentName,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text('NIM: $studentId'),
            const Text('$studentProgram • $studentSemester'),
          ],
        ),
      ),
    );
  }
}
