import 'package:flutter/material.dart';

/// Script sederhana untuk belajar Icon dalam Flutter
/// File ini berisi contoh-contoh dasar penggunaan icon dan styling
class IconScript extends StatelessWidget {
  const IconScript({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Icon Script'),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Basic Icon - Icon dasar
              const Text(
                '1. Basic Icon',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Icon(Icons.home),
                  SizedBox(width: 20),
                  Icon(Icons.settings),
                  SizedBox(width: 20),
                  Icon(Icons.favorite),
                  SizedBox(width: 20),
                  Icon(Icons.star),
                ],
              ),
              const SizedBox(height: 20),

              // 2. Icon dengan Size
              const Text(
                '2. Icon dengan Size',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Icon(Icons.home, size: 16),
                  SizedBox(width: 20),
                  Icon(Icons.home, size: 24),
                  SizedBox(width: 20),
                  Icon(Icons.home, size: 32),
                  SizedBox(width: 20),
                  Icon(Icons.home, size: 48),
                ],
              ),
              const SizedBox(height: 20),

              // 3. Icon dengan Color
              const Text(
                '3. Icon dengan Color',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Icon(Icons.home, color: Colors.red),
                  SizedBox(width: 20),
                  Icon(Icons.home, color: Colors.blue),
                  SizedBox(width: 20),
                  Icon(Icons.home, color: Colors.green),
                  SizedBox(width: 20),
                  Icon(Icons.home, color: Colors.orange),
                ],
              ),
              const SizedBox(height: 20),

              // 4. Icon dengan Text
              const Text(
                '4. Icon dengan Text',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Column(
                    children: [
                      Icon(Icons.home, color: Colors.blue),
                      Text('Home'),
                    ],
                  ),
                  SizedBox(width: 30),
                  Column(
                    children: [
                      Icon(Icons.settings, color: Colors.green),
                      Text('Settings'),
                    ],
                  ),
                  SizedBox(width: 30),
                  Column(
                    children: [
                      Icon(Icons.favorite, color: Colors.red),
                      Text('Favorite'),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 5. Icon dalam Container dengan Background
              const Text(
                '5. Icon dalam Container dengan Background',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.home, color: Colors.white),
                  ),
                  const SizedBox(width: 20),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.settings, color: Colors.white),
                  ),
                  const SizedBox(width: 20),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.favorite, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 6. Icon dengan Circular Background
              const Text(
                '6. Icon dengan Circular Background',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: const Icon(Icons.home, color: Colors.white),
                  ),
                  const SizedBox(width: 20),
                  CircleAvatar(
                    backgroundColor: Colors.green,
                    child: const Icon(Icons.settings, color: Colors.white),
                  ),
                  const SizedBox(width: 20),
                  CircleAvatar(
                    backgroundColor: Colors.red,
                    child: const Icon(Icons.favorite, color: Colors.white),
                  ),
                  const SizedBox(width: 20),
                  CircleAvatar(
                    backgroundColor: Colors.orange,
                    child: const Icon(Icons.star, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 7. Icon dengan Opacity
              const Text(
                '7. Icon dengan Opacity',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Opacity(
                    opacity: 0.3,
                    child: const Icon(Icons.home, color: Colors.blue),
                  ),
                  const SizedBox(width: 20),
                  Opacity(
                    opacity: 0.5,
                    child: const Icon(Icons.home, color: Colors.blue),
                  ),
                  const SizedBox(width: 20),
                  Opacity(
                    opacity: 0.7,
                    child: const Icon(Icons.home, color: Colors.blue),
                  ),
                  const SizedBox(width: 20),
                  Opacity(
                    opacity: 1.0,
                    child: const Icon(Icons.home, color: Colors.blue),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
