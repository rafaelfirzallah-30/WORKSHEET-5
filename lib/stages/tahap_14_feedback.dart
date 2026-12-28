import 'package:flutter/material.dart';
import '../core/student_identity.dart';

class Tahap14FeedbackPage extends StatefulWidget {
  const Tahap14FeedbackPage({super.key});

  @override
  State<Tahap14FeedbackPage> createState() => _Tahap14FeedbackPageState();
}

class _Tahap14FeedbackPageState extends State<Tahap14FeedbackPage> {
  final _formKey = GlobalKey<FormState>();
  final _feedbackCtrl = TextEditingController(
    text: 'Materi responsive layout dan navigasi sangat jelas.',
  );
  bool _isLoading = false;

  @override
  void dispose() {
    _feedbackCtrl.dispose();
    super.dispose();
  }

  Future<void> _confirmAndSend() async {
    if (!_formKey.currentState!.validate()) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Konfirmasi Pengiriman'),
        content: Text(
          'Kirim feedback atas nama $studentLabel?\n\n'
          '"${_feedbackCtrl.text.trim()}"',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Ya, Kirim'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data feedback berhasil disimpan!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 14 - Feedback & Dialog'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  studentLabel,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _feedbackCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Feedback Mahasiswa',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if ((value?.trim().length ?? 0) < 5) {
                      return 'Minimal 5 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _isLoading ? null : _confirmAndSend,
                  icon: _isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                  label: Text(_isLoading ? 'Mengirim...' : 'Kirim Feedback'),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'SnackBar vs AlertDialog:\n'
                    '• SnackBar untuk notifikasi singkat non-blocking (mis. data tersimpan).\n'
                    '• AlertDialog untuk konfirmasi/keputusan penting yang memblokir UI.',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
