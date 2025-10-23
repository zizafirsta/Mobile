import 'dart:convert';
import 'package:http/http.dart' as http;

class HttpService {
  /// Ambil daftar produk dari EscuelaJS
  static Future<List<Map<String, dynamic>>> fetchProducts() async {
    print('🟦 [HTTP] Mengambil daftar produk dari EscuelaJS...');
    try {
      final response =
          await http.get(Uri.parse('https://api.escuelajs.co/api/v1/products'));

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);

        print('✅ Berhasil! Jumlah produk: ${data.length}');
        print('==============================');
        for (var i = 0; i < 5 && i < data.length; i++) {
          final p = data[i];
          print(
              '🧥 [${p['id']}] ${p['title']} — \$${p['price']} (${p['category']['name']})');
        }
        print('==============================');

        // Pastikan semua produk punya gambar valid
        return data
            .map((p) {
              if (p['images'] is List && p['images'].isNotEmpty) {
                // Validasi agar URL https
                final img = (p['images'][0] as String)
                    .replaceAll('[', '')
                    .replaceAll(']', '')
                    .replaceAll('"', '')
                    .trim();
                p['images'][0] = img;
              }
              return p as Map<String, dynamic>;
            })
            .toList();
      } else {
        print('⚠️ Gagal mengambil data. Status code: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('❌ Terjadi error: $e');
      return [];
    }
  }
}
