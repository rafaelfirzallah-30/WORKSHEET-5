import 'package:flutter/material.dart';
import '../core/student_identity.dart';

class Tahap16DebuggingPage extends StatefulWidget {
  const Tahap16DebuggingPage({super.key});

  @override
  State<Tahap16DebuggingPage> createState() => _Tahap16DebuggingPageState();
}

class _Tahap16DebuggingPageState extends State<Tahap16DebuggingPage> {
  bool _isNavigating = false;
  int _pushCount = 0;

  Future<void> _guardedNavigate() async {
    if (_isNavigating) return;
    setState(() {
      _isNavigating = true;
      _pushCount++;
    });
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text('Detail #$_pushCount')),
          body: const Center(
            child: Text('$studentLabel\nNavigasi aman tanpa duplikasi route.'),
          ),
        ),
      ),
    );
    if (!mounted) return;
    setState(() => _isNavigating = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 16 - Debugging Challenge'),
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
              const SizedBox(height: 12),
              _CaseCard(
                title: 'Kasus A - RenderFlex overflow pada Row',
                note: 'Solusi: bungkus Text dengan Expanded agar teks wrap.',
                child: Row(
                  children: const [
                    Icon(Icons.info, color: Color(0xFF1565C0)),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '$studentId - $studentName - teks sangat panjang yang '
                        'sebelumnya menyebabkan overflow kini otomatis turun baris.',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _CaseCard(
                title: 'Kasus B - Unbounded ListView dalam Column',
                note:
                    'Solusi: beri batas tinggi menggunakan Expanded atau SizedBox.',
                child: SizedBox(
                  height: 112,
                  child: ListView(
                    children: const [
                      ListTile(dense: true, title: Text('Item 1: MOB03 Flutter UI')),
                      ListTile(dense: true, title: Text('Item 2: MOB04 Navigation')),
                      ListTile(dense: true, title: Text('Item 3: MOB05 State Mgmt')),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _CaseCard(
                title: 'Kasus C - Keyboard overflow pada Form',
                note:
                    'Solusi: gunakan SingleChildScrollView agar form tetap dapat di-scroll saat keyboard terbuka.',
                child: const TextField(
                  decoration: InputDecoration(
                    labelText: 'Input di bagian bawah',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _CaseCard(
                title: 'Kasus D - Guard Navigasi Ganda',
                note:
                    'Solusi: gunakan flag boolean _isNavigating atau disable tombol saat route sedang dibuka.',
                child: Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _isNavigating ? null : _guardedNavigate,
                        icon: const Icon(Icons.open_in_new),
                        label: const Text('Buka Detail Aman'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Chip(label: Text('Push: $_pushCount')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CaseCard extends StatelessWidget {
  const _CaseCard({
    required this.title,
    required this.note,
    required this.child,
  });

  final String title;
  final String note;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.green, size: 18),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            child,
            const SizedBox(height: 8),
            Text(
              note,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}
