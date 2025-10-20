import 'package:flutter/material.dart';

/// Script sederhana untuk belajar Image dalam Flutter
/// File ini berisi contoh-contoh dasar penggunaan image dan styling
class ImageScript extends StatelessWidget {
  const ImageScript({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Script'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Basic Image dari Network
              const Text(
                '1. Basic Image dari Network',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Image(
                image: NetworkImage('https://picsum.photos/200/200'),
                width: 200,
                height: 200,
              ),
              const SizedBox(height: 20),

              // 1.1. Basic Image dari Assets
              const Text(
                '1.1. Basic Image dari Assets',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              // Catatan: Untuk menggunakan assets, tambahkan gambar ke folder assets/images/
              // dan update pubspec.yaml dengan:
              // flutter:
              //   assets:
              //     - assets/images/
              Image(
                image: AssetImage('assets/images/219983.png'),
                width: 200,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  // Widget yang ditampilkan jika asset tidak ditemukan
                  return Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.image_not_supported,
                          size: 50,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Asset tidak ditemukan\nTambahkan gambar ke assets/images/',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),

              // 2. Image dengan Fit
              const Text(
                '2. Image dengan Fit',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                width: 200,
                height: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: const Image(
                  image: NetworkImage('https://picsum.photos/300/200'),
                  fit: BoxFit.cover, // Mengisi container dengan memotong gambar
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: 200,
                height: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: const Image(
                  image: NetworkImage('https://picsum.photos/300/200'),
                  fit:
                      BoxFit.contain, // Menampilkan gambar utuh dalam container
                ),
              ),
              const SizedBox(height: 20),

              // 3. Image dengan Border Radius
              const Text(
                '3. Image dengan Border Radius',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(20), // Border radius 20
                child: const Image(
                  image: NetworkImage('https://picsum.photos/200/200'),
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(
                  50,
                ), // Border radius 50 (lingkaran)
                child: const Image(
                  image: NetworkImage('https://picsum.photos/200/200'),
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),

              // 4. Image dengan Shadow
              const Text(
                '4. Image dengan Shadow',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: const Image(
                    image: NetworkImage('https://picsum.photos/200/200'),
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 5. Image dengan Opacity
              const Text(
                '5. Image dengan Opacity',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Opacity(
                    opacity: 0.3,
                    child: const Image(
                      image: NetworkImage('https://picsum.photos/200/200'),
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Opacity(
                    opacity: 0.5,
                    child: const Image(
                      image: NetworkImage('https://picsum.photos/200/200'),
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Opacity(
                    opacity: 0.7,
                    child: const Image(
                      image: NetworkImage('https://picsum.photos/200/200'),
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Opacity(
                    opacity: 1.0,
                    child: const Image(
                      image: NetworkImage('https://picsum.photos/200/200'),
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 6. Image dengan Error Widget
              const Text(
                '6. Image dengan Error Widget',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Image(
                image: NetworkImage('https://invalid-url.com/image.jpg'),
                width: 200,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error, size: 50, color: Colors.red),
                        SizedBox(height: 10),
                        Text(
                          'Error Loading Image',
                          style: TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),

              // 7. Image dengan Text Overlay
              const Text(
                '7. Image dengan Text Overlay',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: const Image(
                      image: NetworkImage('https://picsum.photos/200/200'),
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    left: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Text Overlay pada Image',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 8. Image dari Assets dengan Styling
              const Text(
                '8. Image dari Assets dengan Styling',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  // Asset dengan border radius
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image(
                      image: AssetImage('assets/images/sample_image.png'),
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Icon(Icons.image, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 20),
                  // Asset dengan shadow
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image(
                        image: AssetImage('assets/images/sample_image.png'),
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Icon(Icons.image, color: Colors.grey),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 9. Perbedaan NetworkImage vs AssetImage
              const Text(
                '9. Perbedaan NetworkImage vs AssetImage',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NetworkImage:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    Text('• Mengambil gambar dari internet'),
                    Text('• Perlu koneksi internet'),
                    Text('• Loading time tergantung kecepatan internet'),
                    Text(
                      '• Contoh: NetworkImage(\'https://example.com/image.jpg\')',
                    ),
                    SizedBox(height: 10),
                    Text(
                      'AssetImage:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Text('• Mengambil gambar dari folder assets'),
                    Text('• Tidak perlu koneksi internet'),
                    Text('• Loading lebih cepat'),
                    Text('• Contoh: AssetImage(\'assets/images/image.png\')'),
                    SizedBox(height: 10),
                    Text(
                      'Cara menambahkan assets:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                    Text('1. Buat folder assets/images/ di root project'),
                    Text('2. Masukkan gambar ke folder tersebut'),
                    Text('3. Update pubspec.yaml:'),
                    Text('   flutter:'),
                    Text('     assets:'),
                    Text('       - assets/images/'),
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
