import 'package:flutter/material.dart';
import '../core/student_identity.dart';

class Tahap01ResponsiveProblemPage extends StatefulWidget {
  const Tahap01ResponsiveProblemPage({super.key});

  @override
  State<Tahap01ResponsiveProblemPage> createState() =>
      _Tahap01ResponsiveProblemPageState();
}

class _Tahap01ResponsiveProblemPageState
    extends State<Tahap01ResponsiveProblemPage> {
  bool useResponsiveFix = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 1 - Responsive Problem'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                studentLabel,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text('Lebar layar saat ini: ${screenWidth.toStringAsFixed(0)} px'),
              const SizedBox(height: 16),
              const Text(
                '1. Hard-coded width: 500 (masalah di layar < 500 px):',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              // Row memicu peringatan RenderFlex overflow yang terlihat jelas
              Row(
                children: [
                  Container(
                    width: 500,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      border: Border.all(color: Colors.red.shade700, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      '$studentId - $studentName (width tetap: 500 px)',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                '2. Solusi Responsif (double.infinity / Expanded):',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  border: Border.all(color: Colors.green.shade700, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '$studentId - $studentName\nMengikuti lebar parent secara fleksibel.',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                value: useResponsiveFix,
                onChanged: (v) => setState(() => useResponsiveFix = v),
                title: const Text('Tampilkan mode Expanded'),
                subtitle: const Text('Menyesuaikan ruang sisa tanpa overflow'),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Perbedaan: width: 500 meluap di layar sempit (390 px), '
                  'sedangkan double.infinity / Expanded mengikuti constraints '
                  'parent sehingga tampil rapi di semua ukuran layar.',
                ),
              ),
              if (useResponsiveFix) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.teal.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text('Expanded aktif: $studentLabel'),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
