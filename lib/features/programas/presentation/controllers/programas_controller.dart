import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../data/models/programa_model.dart';
import '../../data/repositories/programas_repository.dart';

// StreamProvider para consumir o banco de dados local Drift
final programasListStreamProvider = StreamProvider.autoDispose<List<ProgramaEntity>>((ref) {
  final repository = ref.watch(programasRepositoryProvider);
  return repository.watchLocal();
});

// StateNotifier/Notifier para lidar com ações de criar e sincronizar
class ProgramasController extends StateNotifier<AsyncValue<void>> {
  final ProgramasRepository _repository;

  ProgramasController(this._repository) : super(const AsyncData(null)) {
    // Tenta sincronizar sempre que o controller for instanciado
    syncProgramas();
  }

  Future<void> syncProgramas() async {
    state = const AsyncLoading();
    try {
      await _repository.fetchFromApi();
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<bool> createPrograma(ProgramaRequest request) async {
    state = const AsyncLoading();
    try {
      await _repository.create(request);
      state = const AsyncData(null);
      
      // Sincroniza após a criação para garantir que o banco de dados Drift receba o novo programa
      await syncProgramas();
      return true;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }

  Future<bool> updatePrograma(String id, ProgramaRequest request) async {
    state = const AsyncLoading();
    try {
      await _repository.update(id, request);
      state = const AsyncData(null);
      await syncProgramas();
      return true;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }

  Future<bool> deletePrograma(String id) async {
    state = const AsyncLoading();
    try {
      await _repository.delete(id);
      state = const AsyncData(null);
      // Wait to fetch fresh list just in case, though locally it might already be deleted
      await syncProgramas();
      return true;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }
}

final programasControllerProvider = StateNotifierProvider.autoDispose<ProgramasController, AsyncValue<void>>((ref) {
  final repository = ref.watch(programasRepositoryProvider);
  return ProgramasController(repository);
});
