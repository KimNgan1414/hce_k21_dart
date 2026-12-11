import 'package:flutter/material.dart';
import '../models/san_pham.dart';
import '../services/api_service.dart';
import 'chi_tiet_san_pham.dart';

class TrangChu extends StatefulWidget {
  const TrangChu({super.key});

  @override
  State<TrangChu> createState() => _TrangChuState();
}

class _TrangChuState extends State<TrangChu> {
  late Future<List<SanPham>> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService().layDanhSachSanPham();
  }

  // Tải lại dữ liệu sản phẩm
  void taiLai() {
    setState(() {
      _future = ApiService().layDanhSachSanPham();
    });
  }

  // Chuyển đến trang chi tiết
  void moChiTiet(SanPham sp) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ChiTietSanPham(sanPham: sp),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      // THANH TIÊU ĐỀ
      appBar: AppBar(
        title: const Text(
          'Danh sách sản phẩm',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
        actions: [
          IconButton(
            tooltip: 'Tải lại sản phẩm',
            icon: const Icon(Icons.refresh),
            onPressed: taiLai,
          ),
        ],
      ),

      // LẤY DỮ LIỆU API
      body: FutureBuilder<List<SanPham>>(
        future: _future,
        builder: (context, snapshot) {

          // Đang tải
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Có lỗi
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    color: Colors.red,
                    size: 50,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Lỗi: ${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton.icon(
                    onPressed: taiLai,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Thử lại'),
                  ),
                ],
              ),
            );
          }

          // Danh sách sản phẩm
          final ds = snapshot.data ?? [];

          if (ds.isEmpty) {
            return const Center(
              child: Text('Không có sản phẩm'),
            );
          }// HIỂN THỊ DANH SÁCH SẢN PHẨM
          return LayoutBuilder(
            builder: (context, constraints) {

              return GridView.builder(
                padding: const EdgeInsets.all(16),

                // Tự động chia cột theo màn hình
                gridDelegate:
                    const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 230,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.85,
                ),

                itemCount: ds.length,

                itemBuilder: (context, index) {
                  final sp = ds[index];

                  return Card(
                    margin: EdgeInsets.zero,
                    elevation: 2,
                    color: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),

                    child: InkWell(
                      onTap: () => moChiTiet(sp),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          // HÌNH ẢNH SẢN PHẨM
                          Expanded(
                            flex: 6,
                            child: Container(
                              width: double.infinity,
                              padding:
                                  const EdgeInsets.all(10),
                              color: Colors.white,
                              child: Image.network(
                                sp.hinhAnh,
                                fit: BoxFit.contain,
                                errorBuilder:
                                    (context, error, stack) {
                                  return const Center(
                                    child: Icon(
                                      Icons.image_not_supported,
                                      size: 40,
                                      color: Colors.grey,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),

                          // THÔNG TIN SẢN PHẨM
                          Expanded(
                            flex: 4,
                            child: Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(
                                10, 5, 10, 9,
                              ),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [// Tên sản phẩm
                                  Text(
                                    sp.ten,
                                    maxLines: 2,
                                    overflow:
                                        TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight:
                                          FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  // Giá sản phẩm
                                  Text(
                                    '\$${sp.gia.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight:
                                          FontWeight.bold,
                                      color: Colors.red,
                                    ),
                                  ),

                                  const Spacer(),

                                  // Nút xem chi tiết
                                  const Row(
                                    children: [
                                      Text(
                                        'Xem chi tiết',
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: 12,
                                          fontWeight:
                                              FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(width: 4),
                                      Icon(
                                        Icons.arrow_forward,
                                        color: Colors.blue,
                                        size: 14,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}