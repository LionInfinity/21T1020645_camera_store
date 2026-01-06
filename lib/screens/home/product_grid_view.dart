import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import '../../models/product.dart';
import '../../widgets/product_card.dart';

class ProductGridView extends StatelessWidget {
  final String searchQuery;

  const ProductGridView({Key? key, required this.searchQuery}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Product>>(
      future: ApiService.fetchProducts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Lỗi: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("Không có dữ liệu"));
        } else {
          final allProducts = snapshot.data!;

          final filteredProducts = allProducts.where((p) {
            return p.name.toLowerCase().contains(searchQuery.toLowerCase());
          }).toList();

          if (filteredProducts.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(20.0),
              child: Center(child: Text("Không tìm thấy sản phẩm nào!")),
            );
          }

          return GridView.builder(
            shrinkWrap: true, 
            
            physics: const NeverScrollableScrollPhysics(), 
            
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,          
              childAspectRatio: 0.68,     
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: filteredProducts.length,
            itemBuilder: (ctx, i) => ProductCard(product: filteredProducts[i]),
          );
        }
      },
    );
  }
}