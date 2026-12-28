import 'package:flutter/material.dart';
import '../core/student_identity.dart';

class Tahap03LayoutBuilderPage extends StatelessWidget {
  const Tahap03LayoutBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 3 - LayoutBuilder & Breakpoint'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 600) {
              return CompactLayout(maxWidth: constraints.maxWidth);
            } else if (constraints.maxWidth < 840) {
              return MediumLayout(maxWidth: constraints.maxWidth);
            } else {
              return ExpandedLayout(maxWidth: constraints.maxWidth);
            }
          },
        ),
      ),
    );
  }
}

class CompactLayout extends StatelessWidget {
  const CompactLayout({super.key, required this.maxWidth});

  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.amber.shade50,
      padding: const EdgeInsets.all(14),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _HeaderBadge(
              title: 'Compact (< 600 px)',
              width: maxWidth,
              color: Colors.amber.shade800,
              icon: Icons.smartphone,
            ),
            const SizedBox(height: 10),
            const _SampleBlock(label: 'Panel 1 - Daftar Vertikal', color: Colors.amber),
            const SizedBox(height: 8),
            const _SampleBlock(label: 'Panel 2 - Single Column', color: Colors.orange),
          ],
        ),
      ),
    );
  }
}

class MediumLayout extends StatelessWidget {
  const MediumLayout({super.key, required this.maxWidth});

  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.teal.shade50,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _HeaderBadge(
            title: 'Medium (600 - 839 px)',
            width: maxWidth,
            color: Colors.teal.shade800,
            icon: Icons.tablet_mac,
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: _SampleBlock(label: 'Kolom Kiri', color: Colors.teal)),
              SizedBox(width: 12),
              Expanded(child: _SampleBlock(label: 'Kolom Kanan', color: Colors.cyan)),
            ],
          ),
        ],
      ),
    );
  }
}

class ExpandedLayout extends StatelessWidget {
  const ExpandedLayout({super.key, required this.maxWidth});

  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.indigo.shade50,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _HeaderBadge(
            title: 'Expanded (>= 840 px)',
            width: maxWidth,
            color: Colors.indigo.shade800,
            icon: Icons.desktop_windows,
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: _SampleBlock(label: 'Sidebar Navigasi', color: Colors.indigo)),
              SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: _SampleBlock(label: 'Area Konten Utama', color: Colors.blue),
              ),
              SizedBox(width: 12),
              Expanded(child: _SampleBlock(label: 'Panel Detail', color: Colors.deepPurple)),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderBadge extends StatelessWidget {
  const _HeaderBadge({
    required this.title,
    required this.width,
    required this.color,
    required this.icon,
  });

  final String title;
  final double width;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    '$studentLabel • maxWidth: ${width.toStringAsFixed(0)} px',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SampleBlock extends StatelessWidget {
  const _SampleBlock({required this.label, required this.color});

  final String label;
  final MaterialColor color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: color.shade100,
        border: Border.all(color: color.shade600, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold, color: color.shade900),
      ),
    );
  }
}
