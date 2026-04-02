import 'dart:async';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image/image.dart' as img;
import 'package:intl/intl.dart';

import '../../../../core/database/app_database.dart';
import '../../data/repositories/inspecoes_repository.dart';

final inspecaoFotosProvider = AsyncNotifierProviderFamily<
    InspecaoFotosNotifier, List<InspecaoFotoEntity>, String>(
  InspecaoFotosNotifier.new,
);

class InspecaoFotosNotifier
    extends FamilyAsyncNotifier<List<InspecaoFotoEntity>, String> {
  late String _areaProgramaId;
  late InspecoesRepository _repository;

  @override
  FutureOr<List<InspecaoFotoEntity>> build(String arg) async {
    _areaProgramaId = arg;
    _repository = ref.watch(inspecoesRepositoryProvider);
    return _carregarFotos();
  }

  Future<List<InspecaoFotoEntity>> _carregarFotos() async {
    return await _repository.getFotosPorAreaPrograma(_areaProgramaId);
  }

  Future<void> adicionarFoto(XFile file, {String? descricao}) async {
    state = const AsyncValue.loading();
    try {
      Position? position;
      try {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
        if (permission == LocationPermission.always || permission == LocationPermission.whileInUse) {
          position = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high));
        }
      } catch (e) {
        // Ignorar erro de localização se falhar
      }

      final dateNow = DateTime.now();
      
      // Aplicar marca d'água (Watermark)
      final bytes = File(file.path).readAsBytesSync();
      final image = img.decodeImage(bytes);
      
      if (image != null) {
        final dateFormat = DateFormat('dd/MM/yyyy HH:mm:ss').format(dateNow);
        final locStr = position != null 
            ? 'Lat: ${position.latitude.toStringAsFixed(6)}, Long: ${position.longitude.toStringAsFixed(6)}' 
            : 'Localizacao indisponivel';
        
        final watermarkText = 'SVEGPA - Homologacao\nData: $dateFormat\n$locStr';
        
        img.drawString(
          image, 
          watermarkText, 
          font: img.arial24, 
          color: img.ColorRgb8(255, 0, 0),
        );
        
        File(file.path).writeAsBytesSync(img.encodeJpg(image));
      }

      final foto = InspecaoFotoEntity(
        id: const Uuid().v4(),
        areaProgramaId: _areaProgramaId,
        arquivoPath: file.path,
        latitude: position?.latitude,
        longitude: position?.longitude,
        dataCaptura: dateNow,
        descricao: descricao,
        statusHomologacao: 'aberto',
        idUsuario: null,
        idOrgao: null,
      );

      await _repository.salvarFotoLocal(foto);
      state = AsyncValue.data(await _carregarFotos());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> removerFoto(String id) async {
    state = const AsyncValue.loading();
    try {
      await _repository.deleteFotoLocal(id);
      state = AsyncValue.data(await _carregarFotos());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
