import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = "https://b2473134-e7e3-4273-9d3e-4fdbcdefadde.mock.pstmn.io";

  static Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products'));

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(utf8.decode(response.bodyBytes));
        List<Product> products = body.map((item) => Product.fromJson(item)).toList();
        return products;
      } else {
        throw Exception("Không thể lấy dữ liệu từ Server (Lỗi ${response.statusCode})");
      }
    } catch (e) {
      throw Exception("Lỗi kết nối: $e");
    }
  }

  static Future<Map<String, dynamic>> login(String email, String password) async {
    return {
      "success": true,
      "user": {
        "name": "LionInfinity",
        "email": email,
        "avatar_url": "https://ui-avatars.com/api/?name=Lion+Infinity",
        "member_type": "V.I.P Member"
      }
    };
  }
}