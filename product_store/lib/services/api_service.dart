import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/san_pham.dart';

class ApiService {
  static const String url =
      'https://dummyjson.com/products?limit=20';

  Future<List<SanPham>> layDanhSachSanPham() async {
    final response = await http
        .get(Uri.parse(url))
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final duLieu = jsonDecode(response.body);

      final List<dynamic> danhSachJson =
          duLieu['products'];

      return danhSachJson
          .map((item) => SanPham.fromJson(item))
          .toList();
    } else {
      throw Exception('Không tải được sản phẩm');
    }
  }
}