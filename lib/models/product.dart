class Product {
  final int id;
  final String name;
  final String brand;
  final double price;
  final String imageFile;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageFile,
    this.description = "Sản phẩm máy ảnh chính hãng, bảo hành 24 tháng tại Lion Camera Shop. Hỗ trợ trả góp 0%.",
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      brand: json['brand'] ?? 'SONY',
      price: (json['price'] as num).toDouble(), 
      imageFile: json['image_file'],
      description: json['description'] ?? "Sản phẩm chất lượng cao từ Lion Camera.",
    );
  }
}