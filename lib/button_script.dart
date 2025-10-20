import 'package:flutter/material.dart';

/// Script sederhana untuk belajar Button dalam Flutter
/// File ini berisi contoh-contoh dasar penggunaan button
class ButtonScript extends StatelessWidget {
  const ButtonScript({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Button Script'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. Elevated Button - Button dengan efek elevasi
            const Text(
              '1. Elevated Button',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Fungsi yang dijalankan ketika button ditekan
                print('Elevated Button ditekan!');
              },
              child: const Text('Elevated Button'),
            ),
            const SizedBox(height: 20),

            // 2. Text Button - Button dengan style minimal
            const Text(
              '2. Text Button',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {
                print('Text Button ditekan!');
              },
              child: const Text('Text Button'),
            ),
            const SizedBox(height: 20),

            // 3. Outlined Button - Button dengan border
            const Text(
              '3. Outlined Button',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {
                print('Outlined Button ditekan!');
              },
              child: const Text('Outlined Button'),
            ),
            const SizedBox(height: 20),

            // 4. Icon Button - Button dengan icon
            const Text(
              '4. Icon Button',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            IconButton(
              onPressed: () {
                print('Icon Button ditekan!');
              },
              icon: const Icon(Icons.home),
            ),
            const SizedBox(height: 20),

            // 5. Button dengan Icon dan Text
            const Text(
              '5. Button dengan Icon dan Text',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {
                print('Button dengan icon ditekan!');
              },
              icon: const Icon(Icons.download),
              label: const Text('Download'),
            ),
            const SizedBox(height: 20),

            // 6. Button dengan Custom Style
            const Text(
              '6. Button dengan Custom Style',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                print('Custom Button ditekan!');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // Warna background
                foregroundColor: Colors.white, // Warna text
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              child: const Text('Custom Button'),
            ),
            const SizedBox(height: 20),

            // 7. Disabled Button - Button yang tidak bisa diklik
            const Text(
              '7. Disabled Button',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: null, // null membuat button disabled
              child: const Text('Disabled Button'),
            ),
          ],
        ),
      ),
    );
  }
}
