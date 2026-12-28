import 'package:flutter/material.dart';
import '../core/student_identity.dart';
import '../data/course_data.dart';

class Tahap11AdaptiveNavPage extends StatefulWidget {
  const Tahap11AdaptiveNavPage({super.key, this.initialIndex = 1});

  final int initialIndex;

  @override
  State<Tahap11AdaptiveNavPage> createState() => _Tahap11AdaptiveNavPageState();
}

class _Tahap11AdaptiveNavPageState extends State<Tahap11AdaptiveNavPage> {
  late int selectedIndex = widget.initialIndex;

  void _onSelect(int index) {
    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomePage(),
      _buildCoursesPage(),
      _buildProfilePage(),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isExpanded = constraints.maxWidth >= 840;
        if (!isExpanded) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Tahap 11 - NavigationBar'),
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
            ),
            body: SafeArea(child: pages[selectedIndex]),
            bottomNavigationBar: NavigationBar(
              selectedIndex: selectedIndex,
              onDestinationSelected: _onSelect,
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

        return Scaffold(
          appBar: AppBar(
            title: const Text('Tahap 11 - NavigationRail (Expanded)'),
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Colors.white,
          ),
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: selectedIndex,
                onDestinationSelected: _onSelect,
                labelType: NavigationRailLabelType.all,
                destinations: const [
                  NavigationRailDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: Text('Home'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.school_outlined),
                    selectedIcon: Icon(Icons.school),
                    label: Text('Courses'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: Text('Profile'),
                  ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: pages[selectedIndex]),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHomePage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text(
          studentLabel,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text('Navigasi berpindah otomatis antara NavigationBar dan NavigationRail.'),
      ],
    );
  }

  Widget _buildCoursesPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Text(
            '$studentLabel • Tab Aktif: Courses',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        for (final c in initialCourses)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              title: Text(c['title'] as String),
              subtitle: Text('${c['code']} • ${c['credits']} SKS'),
              trailing: Text(c['status'] as String),
            ),
          ),
      ],
    );
  }

  Widget _buildProfilePage() {
    return const Center(
      child: Text('$studentLabel\n$studentProgram', textAlign: TextAlign.center),
    );
  }
}
