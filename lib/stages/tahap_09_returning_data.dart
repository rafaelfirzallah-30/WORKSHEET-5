import 'package:flutter/material.dart';
import '../core/student_identity.dart';
import '../data/course_data.dart';

class Tahap09ReturningDataPage extends StatefulWidget {
  const Tahap09ReturningDataPage({super.key});

  @override
  State<Tahap09ReturningDataPage> createState() =>
      _Tahap09ReturningDataPageState();
}

class _Tahap09ReturningDataPageState extends State<Tahap09ReturningDataPage> {
  final Set<String> _favorites = {};

  Future<void> _openDetail(Map<String, dynamic> course) async {
    final code = course['code'] as String;
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => Tahap09ConfirmDetailPage(course: course),
      ),
    );
    if (!mounted) return;
    if (result == true) {
      setState(() => _favorites.add(code));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${course['title']} ditambahkan ke Favorite!'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 9 - Returning Data'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: Theme.of(context).colorScheme.primaryContainer,
              padding: const EdgeInsets.all(14),
              child: Text(
                '$studentLabel\nFavorite dipilih: ${_favorites.length} course',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: initialCourses.length,
                itemBuilder: (context, index) {
                  final course = initialCourses[index];
                  final isFav = _favorites.contains(course['code']);
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : Colors.grey,
                      ),
                      title: Text(
                        course['title'] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '${course['code']} • Tap untuk pilih / favorite',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openDetail(course),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Tahap09ConfirmDetailPage extends StatelessWidget {
  const Tahap09ConfirmDetailPage({super.key, required this.course});

  final Map<String, dynamic> course;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pilih ${course['code']}'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                studentLabel,
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              Text(
                course['title'] as String,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(course['description'] as String? ?? ''),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => Navigator.pop(context, true),
                icon: const Icon(Icons.favorite),
                label: const Text('Pilih / Favorite'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Batal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
