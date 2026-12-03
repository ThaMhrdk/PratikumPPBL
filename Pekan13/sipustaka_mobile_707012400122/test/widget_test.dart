import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:sipustaka_mobile_707012400122/config/app_theme.dart';
import 'package:sipustaka_mobile_707012400122/cubits/auth_cubit.dart';
import 'package:sipustaka_mobile_707012400122/cubits/book_cubit.dart';
import 'package:sipustaka_mobile_707012400122/cubits/connectivity_cubit.dart';
import 'package:sipustaka_mobile_707012400122/cubits/loan_cubit.dart';
import 'package:sipustaka_mobile_707012400122/cubits/theme_cubit.dart';
import 'package:sipustaka_mobile_707012400122/main.dart';
import 'package:sipustaka_mobile_707012400122/models/book.dart';
import 'package:sipustaka_mobile_707012400122/models/loan.dart';
import 'package:sipustaka_mobile_707012400122/models/user.dart';
import 'package:sipustaka_mobile_707012400122/pages/book_detail_page.dart';
import 'package:sipustaka_mobile_707012400122/pages/book_form_page.dart';
import 'package:sipustaka_mobile_707012400122/pages/login_page.dart';
import 'package:sipustaka_mobile_707012400122/pages/register_page.dart';
import 'package:sipustaka_mobile_707012400122/services/api_service.dart';
import 'package:sipustaka_mobile_707012400122/services/local_db.dart';
import 'package:sipustaka_mobile_707012400122/widgets/loan_card.dart';

class FakeLocalDb extends LocalDb {
  FakeLocalDb() : super.forTest();

  String? token;
  User? user;
  final Map<String, String> settings = {};
  final List<Book> cachedBooks = [];
  final List<Loan> cachedLoans = [];

  @override
  Future<void> saveSession(String token, User user) async {
    this.token = token;
    this.user = user;
  }

  @override
  Future<String?> getToken() async => token;

  @override
  Future<User?> getSessionUser() async => user;

  @override
  Future<void> updateSessionUser(User user) async {
    this.user = user;
  }

  @override
  Future<void> clearSession() async {
    token = null;
    user = null;
  }

  @override
  Future<String?> getSetting(String key) async => settings[key];

  @override
  Future<void> saveSetting(String key, String value) async {
    settings[key] = value;
  }

  @override
  Future<DateTime?> getLastSync() async {
    final v = settings['last_sync'];
    return v == null ? null : DateTime.tryParse(v);
  }

  @override
  Future<void> saveLastSync(DateTime time) async {
    settings['last_sync'] = time.toIso8601String();
  }

  @override
  Future<void> replaceBooks(List<Book> books) async {
    cachedBooks
      ..clear()
      ..addAll(books);
  }

  @override
  Future<void> saveBook(Book book) async {
    final idx = cachedBooks.indexWhere((b) => b.id == book.id);
    if (idx >= 0) {
      cachedBooks[idx] = book;
    } else {
      cachedBooks.insert(0, book);
    }
  }

  @override
  Future<List<Book>> getBooks() async => List<Book>.from(cachedBooks);

  @override
  Future<Book?> getBook(int id) async {
    for (final b in cachedBooks) {
      if (b.id == id) return b;
    }
    return null;
  }

  @override
  Future<void> deleteBook(int id) async {
    cachedBooks.removeWhere((b) => b.id == id);
  }

  @override
  Future<void> replaceLoans(List<Loan> loans) async {
    cachedLoans
      ..clear()
      ..addAll(loans);
  }

  @override
  Future<void> saveLoan(Loan loan) async {
    final idx = cachedLoans.indexWhere((l) => l.id == loan.id);
    if (idx >= 0) {
      cachedLoans[idx] = loan;
    } else {
      cachedLoans.insert(0, loan);
    }
  }

  @override
  Future<List<Loan>> getLoans() async => List<Loan>.from(cachedLoans);

  @override
  Future<void> deleteLoan(int id) async {
    cachedLoans.removeWhere((l) => l.id == id);
  }

  @override
  Future<void> clearLoans() async {
    cachedLoans.clear();
  }
}

class FakeConnectivityCubit extends ConnectivityCubit {
  @override
  Future<void> startMonitoring() async {}

  void setOnline(bool online) {
    updateResults([online ? ConnectivityResult.wifi : ConnectivityResult.none]);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  ApiService buildMockApi(FakeLocalDb db, {bool serverDown = false}) {
    final client = MockClient((request) async {
      if (serverDown) {
        throw Exception('Offline simulated');
      }
      final path = request.url.path;
      if (path.endsWith('/auth/me') && request.method == 'GET') {
        return http.Response(
          jsonEncode({
            'id': 1,
            'name': 'Muhammad Anantha',
            'email': 'anantha@sipustaka.test',
          }),
          200,
        );
      }
      if (path.endsWith('/books') && request.method == 'GET') {
        return http.Response(
          jsonEncode([
            {
              'id': 1,
              'judul': 'Pemrograman Flutter & SQLite Terpadu',
              'penulis': 'Tim Praktikum PPBL',
              'penerbit': 'Telkom University Press',
              'tahun_terbit': 2026,
              'stok': 5,
              'cover_name': null,
              'cover_url': null,
              'created_at': '2026-12-01T10:00:00.000000Z',
              'updated_at': '2026-12-01T10:00:00.000000Z',
            }
          ]),
          200,
        );
      }
      if (path.endsWith('/loans') && request.method == 'GET') {
        return http.Response(
          jsonEncode([
            {
              'id': 10,
              'book_id': 1,
              'user_id': 1,
              'tanggal_pinjam': '2026-12-01',
              'tanggal_kembali': '2026-12-08',
              'status': 'Dipinjam',
              'book': {
                'id': 1,
                'judul': 'Pemrograman Flutter & SQLite Terpadu',
                'penulis': 'Tim Praktikum PPBL',
                'penerbit': 'Telkom University Press',
                'tahun_terbit': 2026,
                'stok': 5,
                'cover_name': null,
                'cover_url': null,
              },
              'user': {
                'id': 1,
                'name': 'Muhammad Anantha',
                'email': 'anantha@sipustaka.test',
              },
            }
          ]),
          200,
        );
      }
      return http.Response(jsonEncode({'message': 'OK'}), 200);
    });
    return ApiService(client: client, db: db);
  }

  testWidgets('Guest mode, guard Tab 2, dan toggle dark mode di 360x800', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final db = FakeLocalDb();
    final conn = FakeConnectivityCubit();
    final api = buildMockApi(db);

    await tester.pumpWidget(
      SiPustakaApp(
        api: api,
        db: db,
        initialTheme: ThemeMode.light,
        connectivityCubit: conn,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Halo, Tamu'), findsOneWidget);
    expect(find.text('Pemrograman Flutter & SQLite Terpadu'), findsOneWidget);

    await tester.tap(find.byTooltip('Mode gelap'));
    await tester.pumpAndSettle();
    expect(db.settings['theme_mode'], 'dark');

    await tester.tap(find.text('Peminjaman'));
    await tester.pumpAndSettle();
    expect(find.text('Login Sekarang'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Offline session SQLite, cache books/loans, dan UI gelap 360x800', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final db = FakeLocalDb();
    await db.saveSession(
      'mock_token_sqlite',
      const User(
        id: 1,
        name: 'Muhammad Anantha',
        email: 'anantha@sipustaka.test',
      ),
    );
    await db.saveLastSync(DateTime(2026, 12, 1, 9, 0));
    const sampleBook = Book(
      id: 2,
      judul: 'Cache Buku Offline SQLite',
      penulis: 'Tim PPBL',
      penerbit: 'Tel-U Press',
      tahunTerbit: 2026,
      stok: 3,
    );
    db.cachedBooks.add(sampleBook);
    db.cachedLoans.add(
      const Loan(
        id: 20,
        bookId: 2,
        userId: 1,
        tanggalPinjam: '2026-12-01',
        tanggalKembali: '2026-12-08',
        status: 'Dipinjam',
        book: sampleBook,
        user: User(id: 1, name: 'Muhammad Anantha', email: 'a@test.id'),
      ),
    );

    final conn = FakeConnectivityCubit();
    final api = buildMockApi(db, serverDown: true);

    await tester.pumpWidget(
      SiPustakaApp(
        api: api,
        db: db,
        initialTheme: ThemeMode.dark,
        connectivityCubit: conn,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Halo, Muhammad Anantha'), findsOneWidget);
    expect(find.text('Cache Buku Offline SQLite'), findsOneWidget);
    expect(find.textContaining('Offline • data terakhir'), findsOneWidget);

    await tester.tap(find.text('Peminjaman'));
    await tester.pumpAndSettle();
    expect(find.text('Kembalikan'), findsOneWidget);
    expect(tester.takeException(), isNull);

    Widget wrap(Widget child, {bool dark = true}) {
      return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                ThemeCubit(db, dark ? ThemeMode.dark : ThemeMode.light),
          ),
          BlocProvider(create: (_) => FakeConnectivityCubit()),
          BlocProvider(create: (_) => AuthCubit(api)),
          BlocProvider(create: (_) => BookCubit(api, db)),
          BlocProvider(create: (_) => LoanCubit(api, db)),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: dark ? ThemeMode.dark : ThemeMode.light,
          home: child,
        ),
      );
    }

    for (final isDark in [false, true]) {
      await tester.pumpWidget(wrap(const LoginPage(), dark: isDark));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(wrap(const RegisterPage(), dark: isDark));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        wrap(const BookDetailPage(book: sampleBook), dark: isDark),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(wrap(const BookFormPage(), dark: isDark));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(
          body: LoanCard(
            loan: db.cachedLoans.first,
            isMine: false,
            onReturn: () {},
            onDelete: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
