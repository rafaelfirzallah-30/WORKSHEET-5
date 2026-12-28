import 'package:flutter/material.dart';
import '../core/student_identity.dart';

class Tahap13FormValidationPage extends StatefulWidget {
  const Tahap13FormValidationPage({super.key});

  @override
  State<Tahap13FormValidationPage> createState() =>
      _Tahap13FormValidationPageState();
}

class _Tahap13FormValidationPageState extends State<Tahap13FormValidationPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController(text: studentName);
  final _nimCtrl = TextEditingController(text: studentId);
  final _commentCtrl = TextEditingController();
  String? _submittedResult;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _nimCtrl.dispose();
    _commentCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _submittedResult =
            'Feedback valid dari ${_nimCtrl.text.trim()} - ${_nameCtrl.text.trim()}:\n'
            '"${_commentCtrl.text.trim()}"';
      });
    } else {
      setState(() => _submittedResult = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 13 - Form & Validasi'),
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
                  'Form Feedback Praktikum ($studentLabel)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nama',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama wajib diisi';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _nimCtrl,
                  decoration: const InputDecoration(
                    labelText: 'NIM',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.badge),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'NIM wajib diisi';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _commentCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Komentar (minimal 5 karakter)',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                  validator: (value) {
                    final text = value?.trim() ?? '';
                    if (text.isEmpty) {
                      return 'Komentar wajib diisi';
                    }
                    if (text.length < 5) {
                      return 'Komentar minimal 5 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Validasi & Kirim'),
                ),
                if (_submittedResult != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      border: Border.all(color: Colors.green.shade600),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(_submittedResult!),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
