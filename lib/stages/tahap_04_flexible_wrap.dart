import 'package:flutter/material.dart';
import '../core/student_identity.dart';

class Tahap04FlexibleWrapPage extends StatelessWidget {
  const Tahap04FlexibleWrapPage({super.key});

  static const List<String> skills = [
    'Dart',
    'Flutter UI',
    'Responsive',
    'LayoutBuilder',
    'Navigation',
    'Forms',
    'Git & GitHub',
    'REST API',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 4 - Expanded, Flexible, Wrap'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                studentLabel,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                '1. Row dengan Expanded (flex 2 : 1):',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: _buildBox('Panel A (flex: 2)', Colors.blue),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 1,
                    child: _buildBox('Panel B (flex: 1)', Colors.indigo),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                '2. Row dengan Flexible vs Expanded:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text('Flexible (selebar konten)'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Expanded (isi sisa)',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                '3. Wrap (8 Chip skill - pindah baris otomatis):',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: skills
                    .map(
                      (skill) => Chip(
                        avatar: const Icon(Icons.code, size: 16),
                        label: Text(skill),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 20),
              const Text(
                '4. Perbandingan Row biasa (overflow di layar sempit):',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Row(
                children: skills
                    .take(6)
                    .map(
                      (skill) => Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: Chip(label: Text(skill)),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBox(String text, MaterialColor color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 10),
      decoration: BoxDecoration(
        color: color.shade100,
        border: Border.all(color: color.shade600, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold, color: color.shade900),
      ),
    );
  }
}
