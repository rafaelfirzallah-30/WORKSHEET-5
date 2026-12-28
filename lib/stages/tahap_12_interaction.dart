import 'package:flutter/material.dart';
import '../core/student_identity.dart';
import '../data/course_data.dart';

class Tahap12InteractionPage extends StatefulWidget {
  const Tahap12InteractionPage({super.key});

  @override
  State<Tahap12InteractionPage> createState() => _Tahap12InteractionPageState();
}

class _Tahap12InteractionPageState extends State<Tahap12InteractionPage> {
  final Set<String> _favoriteCodes = {'MOB04'};
  String _lastAction = 'Belum ada interaksi';

  void _toggleFavorite(String code, String title) {
    setState(() {
      if (_favoriteCodes.contains(code)) {
        _favoriteCodes.remove(code);
        _lastAction = 'Menghapus favorite: $title';
      } else {
        _favoriteCodes.add(code);
        _lastAction = 'Menambahkan favorite: $title';
      }
    });
  }

  void _showLongPressInfo(Map<String, dynamic> course) {
    setState(() {
      _lastAction = 'Long press: ${course['code']} (${course['credits']} SKS)';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${course['title']}: ${course['description']}',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 12 - Interaction'),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    studentLabel,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text('Favorite: ${_favoriteCodes.length} • $_lastAction'),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: initialCourses.length,
                itemBuilder: (context, index) {
                  final course = initialCourses[index];
                  final code = course['code'] as String;
                  final title = course['title'] as String;
                  final isFav = _favoriteCodes.contains(code);

                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    clipBehavior: Clip.antiAlias,
                    child: GestureDetector(
                      onLongPress: () => _showLongPressInfo(course),
                      child: InkWell(
                        onTap: () => _toggleFavorite(code, title),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      title,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '$code • Tap: toggle favorite • Tekan lama: info',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () => _toggleFavorite(code, title),
                                icon: Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFav ? Colors.red : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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
