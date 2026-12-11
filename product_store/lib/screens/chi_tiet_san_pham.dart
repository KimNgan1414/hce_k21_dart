import 'package:flutter/material.dart';
import '../models/san_pham.dart';

class ChiTietSanPham extends StatelessWidget {
  final SanPham sanPham;

  const ChiTietSanPham({
    super.key,
    required this.sanPham,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết sản phẩm'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            // Hình ảnh sản phẩm
            Image.network(
              sanPham.hinhAnh,
              height: 250,
              width: double.infinity,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stack) {
                return const Icon(
                  Icons.image_not_supported,
                  size: 100,
                );
              },
            ),

            const SizedBox(height: 20),

            // Tên sản phẩm
            Text(
              sanPham.ten,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Giá sản phẩm
            Text(
              '\$${sanPham.gia.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.red,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              'Danh mục: ${sanPham.danhMuc}',
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 15),

            const Text(
              'Mô tả sản phẩm:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              sanPham.moTa,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            // Nút quay lại
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Quay lại'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}