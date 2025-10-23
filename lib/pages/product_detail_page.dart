import 'package:flutter/material.dart';

class ProductDetailPage extends StatelessWidget {
  final String productName;
  final String? imageUrl;
  final String? description; // ✅ Tambahan deskripsi (opsional)

  const ProductDetailPage({
    super.key,
    required this.productName,
    this.imageUrl,
    this.description, // ✅ Tambahkan di konstruktor
  });

  @override
  Widget build(BuildContext context) {
    final bool hasImage =
        imageUrl != null && imageUrl!.isNotEmpty && imageUrl!.startsWith('http');

    return Scaffold(
      appBar: AppBar(
        title: Text(productName),
        backgroundColor: Colors.lightBlue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: productName,
              child: hasImage
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        imageUrl!,
                        height: 250,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.broken_image,
                          size: 120,
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : const Icon(
                      Icons.local_laundry_service,
                      size: 150,
                      color: Colors.blueAccent,
                    ),
            ),
            const SizedBox(height: 20),
            Text(
              productName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            if (hasImage)
              const Text(
                'Gambar produk dari API EscuelaJS',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              )
            else
              const Text(
                'Produk ini tidak memiliki gambar dari API',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
            const SizedBox(height: 20),
            // ✅ Tambahan: Deskripsi produk
            if (description != null && description!.isNotEmpty)
              Text(
                description!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              )
            else
              const Text(
                'Deskripsi tidak tersedia.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                  fontStyle: FontStyle.italic,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
