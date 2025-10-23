import 'package:dio/dio.dart';

class DioService {
  static Future<List<String>> fetchProductsWithProgress(
      Function(double) onProgress) async {
    final dio = Dio();
    try {
      final response = await dio.get(
        'https://api.escuelajs.co/api/v1/products',
        onReceiveProgress: (received, total) {
          if (total != -1) {
            onProgress(received / total);
          }
        },
      );

      // ✅ Perbaikan di sini
      final List products = response.data; // langsung ambil list
      return products.map<String>((p) => p['title'].toString()).toList();
    } catch (e) {
      print('❌ Dio Error: $e');
      return [];
    }
  }

  static Future<void> testDioPerformance() async {
    final dio = Dio();
    final stopwatch = Stopwatch()..start();
    print('🟣 [DIO] Starting request...');
    try {
      final response = await dio.get('https://api.escuelajs.co/api/v1/products');
      stopwatch.stop();

      // ✅ Perbaikan di sini juga
      print('==============================');
      print('🌐 DIO TEST RESULT');
      print('Status Code : ${response.statusCode}');
      print('Response Time: ${stopwatch.elapsedMilliseconds} ms');
      print('Data Length  : ${(response.data as List).length}');
      print('==============================');
    } catch (e) {
      stopwatch.stop();
      print('❌ DIO Error: $e');
    }
  }
}
