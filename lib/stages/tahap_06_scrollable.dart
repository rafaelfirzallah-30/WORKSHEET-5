import 'package:flutter/material.dart';
import '../core/student_identity.dart';

class Tahap06ScrollablePage extends StatefulWidget {
  const Tahap06ScrollablePage({super.key});

  @override
  State<Tahap06ScrollablePage> createState() => _Tahap06ScrollablePageState();
}

class _Tahap06ScrollablePageState extends State<Tahap06ScrollablePage> {
  final _nameCtrl = TextEditingController(text: studentName);
  final _nimCtrl = TextEditingController(text: studentId);
  final _noteCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _nimCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 6 - Scrollable & Keyboard'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottomInset * 0.1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        studentLabel,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text('$studentProgram • $studentSemester'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Form Profil & Catatan Praktikum',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nama Mahasiswa',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _nimCtrl,
                decoration: const InputDecoration(
                  labelText: 'NIM',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Email Kampus',
                  border: OutlineInputBorder(),
                  hintText: 'nama@student.undiksha.ac.id',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _noteCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Catatan Pengalaman Layout',
                  border: OutlineInputBorder(),
                  hintText: 'Tulis catatan ketika keyboard dibuka...',
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Kapan pakai ListView vs SingleChildScrollView?\n'
                  '• SingleChildScrollView: cocok untuk konten statis/form pendek '
                  'karena seluruh child dibangun sekaligus.\n'
                  '• ListView.builder: lebih tepat untuk daftar panjang/dinamis '
                  'karena mendukung lazy rendering (lebih hemat memori).',
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Profil $studentLabel siap disimpan'),
                    ),
                  );
                },
                icon: const Icon(Icons.save),
                label: const Text('Simpan Profil'),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
