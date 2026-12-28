import 'package:flutter/material.dart';
import '../core/student_identity.dart';

class Tahap02MediaQueryPage extends StatelessWidget {
  const Tahap02MediaQueryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final size = media.size;
    final orientation = media.orientation;
    final category = size.width < 600 ? 'Compact' : 'Wide';
    final isCompact = size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 2 - MediaQuery'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        studentName,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('NIM: $studentId • $studentProgram'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isCompact
                      ? Colors.orange.shade50
                      : Colors.green.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isCompact
                        ? Colors.orange.shade600
                        : Colors.green.shade600,
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      orientation == Orientation.portrait
                          ? Icons.stay_current_portrait
                          : Icons.stay_current_landscape,
                      size: 48,
                      color: isCompact
                          ? Colors.orange.shade800
                          : Colors.green.shade800,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: isCompact
                            ? Colors.orange.shade900
                            : Colors.green.shade900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isCompact
                          ? 'Lebar layar < 600 px'
                          : 'Lebar layar >= 600 px',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _InfoTile(
                icon: Icons.width_normal,
                label: 'Width',
                value: '${size.width.toStringAsFixed(0)} px',
              ),
              _InfoTile(
                icon: Icons.height,
                label: 'Height',
                value: '${size.height.toStringAsFixed(0)} px',
              ),
              _InfoTile(
                icon: Icons.screen_rotation,
                label: 'Orientation',
                value: orientation.name.toUpperCase(),
              ),
              _InfoTile(
                icon: Icons.aspect_ratio,
                label: 'Device Pixel Ratio',
                value: media.devicePixelRatio.toStringAsFixed(1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(label),
        trailing: Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
