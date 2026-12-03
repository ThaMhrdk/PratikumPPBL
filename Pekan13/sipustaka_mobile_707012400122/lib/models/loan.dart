import 'book.dart';
import 'user.dart';

// ============================================================
// MODEL PEMINJAMAN (TABEL loans LARAVEL + SQLITE)
// ============================================================
class Loan {
  final int id;
  final int bookId;
  final int userId;
  final String tanggalPinjam;
  final String? tanggalKembali;
  final String status;
  final Book? book;
  final User? user;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Loan({
    required this.id,
    required this.bookId,
    required this.userId,
    required this.tanggalPinjam,
    this.tanggalKembali,
    required this.status,
    this.book,
    this.user,
    this.createdAt,
    this.updatedAt,
  });

  factory Loan.fromJson(Map<String, dynamic> json) {
    return Loan(
      id: int.parse(json['id'].toString()),
      bookId: int.tryParse(json['book_id'].toString()) ?? 0,
      userId: int.tryParse(json['user_id'].toString()) ?? 0,
      tanggalPinjam: json['tanggal_pinjam']?.toString() ?? '',
      tanggalKembali: json['tanggal_kembali']?.toString(),
      status: json['status']?.toString() ?? 'Dipinjam',
      book: json['book'] is Map<String, dynamic>
          ? Book.fromJson(json['book'] as Map<String, dynamic>)
          : null,
      user: json['user'] is Map<String, dynamic>
          ? User.fromJson(json['user'] as Map<String, dynamic>)
          : null,
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '')
          ?.toLocal(),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? '')
          ?.toLocal(),
    );
  }

  /// Mengubah objek Loan menjadi satu baris tabel loans pada SQLite.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'book_id': bookId,
      'user_id': userId,
      'tanggal_pinjam': tanggalPinjam,
      'tanggal_kembali': tanggalKembali,
      'status': status,
      'book_judul': book?.judul,
      'book_penulis': book?.penulis,
      'user_name': user?.name,
      'user_email': user?.email,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'synced_at': DateTime.now().toIso8601String(),
    };
  }

  /// Membaca baris tabel loans SQLite menjadi objek Loan lengkap saat offline.
  factory Loan.fromMap(Map<String, dynamic> map) {
    final bookJudul = map['book_judul']?.toString();
    final userName = map['user_name']?.toString();
    final bId = (map['book_id'] as num?)?.toInt() ?? 0;
    final uId = (map['user_id'] as num?)?.toInt() ?? 0;
    return Loan(
      id: map['id'] as int,
      bookId: bId,
      userId: uId,
      tanggalPinjam: map['tanggal_pinjam']?.toString() ?? '',
      tanggalKembali: map['tanggal_kembali']?.toString(),
      status: map['status']?.toString() ?? 'Dipinjam',
      book: (bookJudul != null && bookJudul.isNotEmpty)
          ? Book(
              id: bId,
              judul: bookJudul,
              penulis: map['book_penulis']?.toString() ?? '',
              penerbit: '',
              tahunTerbit: 0,
              stok: 0,
            )
          : null,
      user: (userName != null && userName.isNotEmpty)
          ? User(
              id: uId,
              name: userName,
              email: map['user_email']?.toString() ?? '',
            )
          : null,
      createdAt: DateTime.tryParse(map['created_at']?.toString() ?? ''),
      updatedAt: DateTime.tryParse(map['updated_at']?.toString() ?? ''),
    );
  }

  bool get isReturned => status.toLowerCase() == 'dikembalikan';
}
