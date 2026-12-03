// ============================================================
// MODEL USER (ANGGOTA PERPUSTAKAAN)
// ============================================================
class User {
  final int id;
  final String name;
  final String email;

  const User({
    required this.id,
    required this.name,
    required this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: int.parse(json['id'].toString()),
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
    );
  }

  /// Mengubah objek User menjadi baris tabel session SQLite.
  Map<String, dynamic> toMap() {
    return {'user_id': id, 'name': name, 'email': email};
  }

  /// Membaca baris tabel session SQLite kembali menjadi objek User.
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['user_id'] as int,
      name: map['name']?.toString() ?? '',
      email: map['email']?.toString() ?? '',
    );
  }
}
