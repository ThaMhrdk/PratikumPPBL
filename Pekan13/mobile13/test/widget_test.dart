import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:mobile13/config/app_theme.dart';
import 'package:mobile13/cubits/auth_cubit.dart';
import 'package:mobile13/cubits/connectivity_cubit.dart';
import 'package:mobile13/cubits/post_cubit.dart';
import 'package:mobile13/cubits/theme_cubit.dart';
import 'package:mobile13/main.dart';
import 'package:mobile13/models/post.dart';
import 'package:mobile13/models/user.dart';
import 'package:mobile13/pages/login_page.dart';
import 'package:mobile13/pages/post_detail_page.dart';
import 'package:mobile13/pages/post_form_page.dart';
import 'package:mobile13/pages/register_page.dart';
import 'package:mobile13/services/api_service.dart';
import 'package:mobile13/services/local_db.dart';

class FakeLocalDb extends LocalDb {
  FakeLocalDb() : super.forTest();

  String? token;
  User? user;
  final Map<String, String> settings = {};
  final List<Post> cachedPosts = [];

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
  Future<void> replacePosts(List<Post> posts) async {
    cachedPosts
      ..clear()
      ..addAll(posts);
  }

  @override
  Future<void> savePost(Post post) async {
    final idx = cachedPosts.indexWhere((p) => p.id == post.id);
    if (idx >= 0) {
      cachedPosts[idx] = post;
    } else {
      cachedPosts.insert(0, post);
    }
  }

  @override
  Future<List<Post>> getPosts() async => List<Post>.from(cachedPosts);

  @override
  Future<Post?> getPost(int id) async {
    for (final p in cachedPosts) {
      if (p.id == id) return p;
    }
    return null;
  }

  @override
  Future<void> deletePost(int id) async {
    cachedPosts.removeWhere((p) => p.id == id);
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
      if (request.url.path.endsWith('/posts') && request.method == 'GET') {
        return http.Response(
          jsonEncode([
            {
              'id': 1,
              'user_id': 1,
              'title': 'Artikel Offline-First SQLite Modul 13',
              'content': 'Cache SQLite menyimpan artikel untuk mode offline.',
              'file_name': 'modul13_sqlite.pdf',
              'file_url': 'http://192.168.137.1:8000/api/posts/1/file',
              'created_at': '2026-12-01T10:00:00.000000Z',
              'updated_at': '2026-12-01T10:00:00.000000Z',
            }
          ]),
          200,
        );
      }
      return http.Response(jsonEncode({'message': 'OK'}), 200);
    });
    return ApiService(client: client, db: db);
  }

  testWidgets('HomePage online, offline cache SQLite, dan dark mode 360x800', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final db = FakeLocalDb();
    db.cachedPosts.add(
      Post(
        id: 99,
        userId: 1,
        title: 'Cache Artikel Tersimpan Offline',
        content: 'Artikel dari SQLite sebelum sinkronisasi server.',
        createdAt: DateTime(2026, 12, 1, 9, 0),
        updatedAt: DateTime(2026, 12, 1, 9, 0),
      ),
    );
    await db.saveLastSync(DateTime(2026, 12, 1, 9, 5));

    final conn = FakeConnectivityCubit();
    final api = buildMockApi(db, serverDown: false);

    await tester.pumpWidget(
      MyApp(
        api: api,
        db: db,
        initialTheme: ThemeMode.light,
        connectivityCubit: conn,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Halo, Tamu'), findsOneWidget);
    expect(find.text('Artikel Offline-First SQLite Modul 13'), findsOneWidget);
    expect(find.textContaining('Online'), findsOneWidget);

    await tester.tap(find.byTooltip('Mode gelap'));
    await tester.pumpAndSettle();
    expect(db.settings['theme_mode'], 'dark');

    conn.setOnline(false);
    await tester.pumpAndSettle();
    expect(find.textContaining('Offline • data terakhir'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Halaman sekunder tampil bersih dalam mode terang & gelap 360x800', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final db = FakeLocalDb();
    final api = buildMockApi(db);
    final samplePost = Post(
      id: 1,
      userId: 1,
      title: 'Contoh Judul Artikel',
      content: 'Konten artikel pengujian antarmuka responsif mode gelap.',
      fileName: 'lampiran.pdf',
      fileUrl: 'http://192.168.137.1:8000/api/posts/1/file',
      createdAt: DateTime(2026, 12, 1, 10, 0),
      updatedAt: DateTime(2026, 12, 1, 10, 0),
    );

    Widget wrapWithProviders(Widget child, {bool dark = false}) {
      return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                ThemeCubit(db, dark ? ThemeMode.dark : ThemeMode.light),
          ),
          BlocProvider(create: (_) => FakeConnectivityCubit()),
          BlocProvider(create: (_) => AuthCubit(api)),
          BlocProvider(create: (_) => PostCubit(api, db)),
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
      await tester.pumpWidget(
        wrapWithProviders(const LoginPage(), dark: isDark),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        wrapWithProviders(const RegisterPage(), dark: isDark),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        wrapWithProviders(PostDetailPage(post: samplePost), dark: isDark),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        wrapWithProviders(const PostFormPage(), dark: isDark),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });
}
