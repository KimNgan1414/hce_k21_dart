class SanPham {
  final int id;
  final String ten;
  final String moTa;
  final double gia;
  final String hinhAnh;
  final String danhMuc;

  SanPham({
    required this.id,
    required this.ten,
    required this.moTa,
    required this.gia,
    required this.hinhAnh,
    required this.danhMuc,
  });

  factory SanPham.fromJson(Map<String, dynamic> json) {
    return SanPham(
      id: json['id'] as int,
      ten: json['title'] as String? ?? '',
      moTa: json['description'] as String? ?? '',
      gia: (json['price'] as num).toDouble(),
      hinhAnh: json['thumbnail'] as String? ?? '',
      danhMuc: json['category'] as String? ?? '',
    );
  }
}