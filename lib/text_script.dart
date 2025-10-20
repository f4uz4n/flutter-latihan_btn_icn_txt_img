import 'package:flutter/material.dart';

/// Script sederhana untuk belajar Text dalam Flutter
/// File ini berisi contoh-contoh dasar penggunaan text dan styling
class TextScript extends StatelessWidget {
  const TextScript({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text Script'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Basic Text - Text dasar tanpa styling
              const Text(
                '1. Basic Text',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text('Ini adalah contoh text dasar tanpa styling khusus.'),
              const SizedBox(height: 20),

              // 2. Text dengan Font Size
              const Text(
                '2. Text dengan Font Size',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text('Font Size 12', style: TextStyle(fontSize: 12)),
              const Text('Font Size 16', style: TextStyle(fontSize: 16)),
              const Text('Font Size 20', style: TextStyle(fontSize: 20)),
              const Text('Font Size 24', style: TextStyle(fontSize: 24)),
              const SizedBox(height: 20),

              // 3. Text dengan Font Weight
              const Text(
                '3. Text dengan Font Weight',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Font Weight Normal',
                style: TextStyle(fontWeight: FontWeight.normal),
              ),
              const Text(
                'Font Weight Bold',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // 4. Text dengan Color
              const Text(
                '4. Text dengan Color',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text('Text Merah', style: TextStyle(color: Colors.red)),
              const Text('Text Biru', style: TextStyle(color: Colors.blue)),
              const Text('Text Hijau', style: TextStyle(color: Colors.green)),
              const SizedBox(height: 20),

              // 5. Text dengan Font Style
              const Text(
                '5. Text dengan Font Style',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Font Style Normal',
                style: TextStyle(fontStyle: FontStyle.normal),
              ),
              const Text(
                'Font Style Italic',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 20),

              // 6. Text dengan Decoration
              const Text(
                '6. Text dengan Decoration',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Text dengan Underline',
                style: TextStyle(decoration: TextDecoration.underline),
              ),
              const Text(
                'Text dengan Line Through',
                style: TextStyle(decoration: TextDecoration.lineThrough),
              ),
              const SizedBox(height: 20),

              // 7. Text dengan Background Color
              const Text(
                '7. Text dengan Background Color',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Text('Text dengan Background Kuning'),
              ),
              const SizedBox(height: 20),

              // 8. Rich Text - Text dengan berbagai style
              const Text(
                '8. Rich Text',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Text biasa ',
                      style: TextStyle(fontSize: 16),
                    ),
                    TextSpan(
                      text: 'Text Bold ',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    TextSpan(
                      text: 'Text Italic',
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: Colors.blue,
                      ),
                    ),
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
