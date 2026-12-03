// ============================================================
// MODEL BUKU (TABEL books LARAVEL + SQLITE)
// ============================================================
class Book {
  final int id;
  final String judul;
  final String penulis;
  final String penerbit;
  final int tahunTerbit;
  final int stok;
  final String? coverName;
  final String? coverUrl;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Book({
    required this.id,
    required this.judul,
    required this.penulis,
    required this.penerbit,
    required this.tahunTerbit,
    required this.stok,
    this.coverName,
    this.coverUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: int.parse(json['id'].toString()),
      judul: json['judul']?.toString() ?? '',
      penulis: json['penulis']?.toString() ?? '',
      penerbit: json['penerbit']?.toString() ?? '',
      tahunTerbit: int.tryParse(json['tahun_terbit'].toString()) ?? 0,
      stok: int.tryParse(json['stok'].toString()) ?? 0,
      coverName: json['cover_name']?.toString(),
      coverUrl: json['cover_url']?.toString(),
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '')
          ?.toLocal(),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? '')
          ?.toLocal(),
    );
  }

  /// Mengubah objek Book menjadi satu baris tabel books pada SQLite.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'judul': judul,
      'penulis': penulis,
      'penerbit': penerbit,
      'tahun_terbit': tahunTerbit,
      'stok': stok,
      'cover_name': coverName,
      'cover_url': coverUrl,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'synced_at': DateTime.now().toIso8601String(),
    };
  }

  /// Membaca baris tabel books SQLite kembali menjadi objek Book saat offline.
  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['id'] as int,
      judul: map['judul']?.toString() ?? '',
      penulis: map['penulis']?.toString() ?? '',
      penerbit: map['penerbit']?.toString() ?? '',
      tahunTerbit: (map['tahun_terbit'] as num?)?.toInt() ?? 0,
      stok: (map['stok'] as num?)?.toInt() ?? 0,
      coverName: map['cover_name']?.toString(),
      coverUrl: map['cover_url']?.toString(),
      createdAt: DateTime.tryParse(map['created_at']?.toString() ?? ''),
      updatedAt: DateTime.tryParse(map['updated_at']?.toString() ?? ''),
    );
  }

  /// Apakah buku memiliki URL sampul dari server?
  bool get hasCover => coverUrl != null && coverUrl!.isNotEmpty;

  /// URL sampul dengan penanda versi agar gambar terbaru tidak tertahan cache.
  String get coverImageUrl =>
      '$coverUrl?v=${updatedAt?.millisecondsSinceEpoch ?? 0}';
}
