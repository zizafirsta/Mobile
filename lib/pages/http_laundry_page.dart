import 'package:flutter/material.dart';
import '../services/http_service.dart';
import 'product_detail_page.dart';

class HttpLaundryPage extends StatefulWidget {
  const HttpLaundryPage({super.key});

  @override
  State<HttpLaundryPage> createState() => _HttpLaundryPageState();
}

class _HttpLaundryPageState extends State<HttpLaundryPage> {
  List<Map<String, dynamic>> apiProducts = [];
  List<Map<String, dynamic>> filteredProducts = [];
  bool isLoading = true;
  int? _tappedIndex;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProducts();

    _searchController.addListener(() {
      final query = _searchController.text.toLowerCase();
      setState(() {
        filteredProducts = apiProducts
            .where((p) => p['title']
                .toString()
                .toLowerCase()
                .contains(query))
            .toList();
      });
    });
  }

  Future<void> loadProducts() async {
    setState(() => isLoading = true);
    final data = await HttpService.fetchProducts();
    setState(() {
      apiProducts = data;
      filteredProducts = data;
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int crossAxisCount = (MediaQuery.of(context).size.width ~/ 180).clamp(2, 4);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Produk HTTP'),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: loadProducts,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari produk...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: Colors.lightBlue),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredProducts.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 3 / 4,
                    ),
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      final bool isTapped = _tappedIndex == index;

                      return GestureDetector(
                        onTapDown: (_) => setState(() => _tappedIndex = index),
                        onTapUp: (_) {
                          Future.delayed(const Duration(milliseconds: 150), () {
                            setState(() => _tappedIndex = null);
                          });
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              transitionDuration:
                                  const Duration(milliseconds: 450),
                              pageBuilder:
                                  (context, animation, secondaryAnimation) =>
                                      ProductDetailPage(
                                          productName: product['title']),
                              transitionsBuilder: (context, animation,
                                  secondaryAnimation, child) {
                                final fade = CurvedAnimation(
                                  parent: animation,
                                  curve: Curves.easeInOut,
                                );
                                return FadeTransition(
                                    opacity: fade, child: child);
                              },
                            ),
                          );
                        },
                        onTapCancel: () => setState(() => _tappedIndex = null),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          transform:
                              Matrix4.identity()..scale(isTapped ? 1.05 : 1.0),
                          decoration: BoxDecoration(
                            color: isTapped
                                ? Colors.lightBlue.shade300
                                : Colors.lightBlue.shade100,
                            borderRadius:
                                BorderRadius.circular(isTapped ? 24 : 12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Hero(
                                tag: product['id'].toString(),
                                child: Icon(
                                  Icons.local_laundry_service,
                                  size: isTapped ? 60 : 50,
                                  color: isTapped
                                      ? Colors.white
                                      : Colors.blueGrey.shade700,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                product['title'] ?? 'Tanpa nama',
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: isTapped ? 18 : 16,
                                  color:
                                      isTapped ? Colors.white : Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "\$${product['price']}",
                                style: TextStyle(
                                  color:
                                      isTapped ? Colors.white70 : Colors.blue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
