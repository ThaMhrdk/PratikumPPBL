import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/loan.dart';
import '../services/api_service.dart';
import '../services/local_db.dart';
import '../utils/helpers.dart';
import 'loan_state.dart';

// ============================================================
// LOAN CUBIT SIPUSTAKA (OFFLINE-FIRST SQLITE + API)
// ============================================================
class LoanCubit extends Cubit<LoanState> {
  final ApiService api;
  final LocalDb db;

  LoanCubit(this.api, this.db) : super(const LoanState());

  Future<void> loadLoans() async {
    if (state.loans.isEmpty) {
      final cached = await db.getLoans();
      final lastSync = await db.getLastSync();
      emit(state.copyWith(
        loans: cached,
        lastSync: lastSync,
        isLoading: cached.isEmpty,
      ));
    }
    await syncLoans();
  }

  Future<void> syncLoans({bool notify = false}) async {
    if (state.isSyncing) return;
    emit(state.copyWith(isSyncing: true, isLoading: state.isLoading));
    try {
      final loans = await api.getLoans();
      final now = DateTime.now();
      await db.replaceLoans(loans);
      await db.saveLastSync(now);
      emit(state.copyWith(
        loans: loans,
        isOffline: false,
        lastSync: now,
        message: notify ? 'Data peminjaman berhasil disinkronkan' : null,
      ));
    } on ApiException catch (e) {
      emit(state.copyWith(
        isOffline: e.statusCode == 0,
        errorText: state.loans.isEmpty ? e.message : null,
      ));
    }
  }

  Future<bool> createLoan({
    required int bookId,
    required String tanggalPinjam,
    String? tanggalKembali,
  }) async {
    emit(state.copyWith(isSaving: true));
    try {
      final created = await api.createLoan(
        bookId: bookId,
        tanggalPinjam: tanggalPinjam,
        tanggalKembali: tanggalKembali,
      );
      await db.saveLoan(created);
      emit(state.copyWith(
        loans: [created, ...state.loans],
        message: 'Peminjaman buku berhasil dicatat',
      ));
      return true;
    } on ApiException catch (e) {
      _emitError(e);
      return false;
    }
  }

  Future<bool> markReturned(Loan loan) async {
    emit(state.copyWith(isSaving: true));
    try {
      final updated = await api.updateLoan(
        id: loan.id,
        status: 'Dikembalikan',
        tanggalKembali: loan.tanggalKembali ?? formatIsoDate(DateTime.now()),
      );
      await db.saveLoan(updated);
      emit(state.copyWith(
        loans: state.loans.map((l) => l.id == updated.id ? updated : l).toList(),
        message: 'Status peminjaman diubah menjadi Dikembalikan',
      ));
      return true;
    } on ApiException catch (e) {
      _emitError(e);
      return false;
    }
  }

  Future<bool> deleteLoan(int id) async {
    emit(state.copyWith(isSaving: true));
    try {
      await api.deleteLoan(id);
      await db.deleteLoan(id);
      emit(state.copyWith(
        loans: state.loans.where((l) => l.id != id).toList(),
        message: 'Data peminjaman berhasil dihapus',
      ));
      return true;
    } on ApiException catch (e) {
      _emitError(e);
      return false;
    }
  }

  Future<void> clearLoans() async {
    await db.clearLoans();
    emit(const LoanState());
  }

  void _emitError(ApiException e) {
    final offline = e.statusCode == 0;
    emit(state.copyWith(
      isOffline: offline ? true : null,
      message: offline
          ? 'Tidak ada koneksi. Perubahan peminjaman hanya bisa '
              'dilakukan saat online.'
          : e.message,
      isError: true,
    ));
  }
}
