import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'dms_coord_field.dart';

/// Bloco responsivo de captura de coordenadas geográficas.
///
/// - Desktop (>= 600px): Latitude | Longitude lado a lado + botão GPS à direita.
/// - Mobile (< 600px): Botão GPS full-width no topo, depois lat e lng empilhados.
///
/// O bloco é envolvido em um Card com borda colorida para destaque visual.
class GeoLocationBlock extends StatefulWidget {
  final TextEditingController latController;
  final TextEditingController lngController;

  /// Título opcional do bloco (padrão: "Coordenadas Geográficas")
  final String title;

  /// Cor de destaque do card/botão (padrão: primaryColor do tema)
  final Color? accentColor;

  const GeoLocationBlock({
    super.key,
    required this.latController,
    required this.lngController,
    this.title = 'Coordenadas Geográficas',
    this.accentColor,
  });

  @override
  State<GeoLocationBlock> createState() => _GeoLocationBlockState();
}

class _GeoLocationBlockState extends State<GeoLocationBlock> {
  bool _loadingGps = false;
  String? _gpsError;

  Future<void> _captureGps() async {
    setState(() {
      _loadingGps = true;
      _gpsError = null;
    });
    try {
      // Verifica permissão
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        setState(() => _gpsError = 'Permissão de localização negada.');
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings:
            const LocationSettings(accuracy: LocationAccuracy.high),
      );
      widget.latController.text = pos.latitude.toStringAsFixed(6);
      widget.lngController.text = pos.longitude.toStringAsFixed(6);
    } catch (e) {
      setState(() => _gpsError = 'Não foi possível obter o GPS: $e');
    } finally {
      if (mounted) setState(() => _loadingGps = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.accentColor ?? Theme.of(context).colorScheme.primary;
    final isWide = MediaQuery.of(context).size.width >= 600;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withValues(alpha: 0.35), width: 1.5),
        color: accent.withValues(alpha: 0.04),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Cabeçalho ──────────────────────────────────────────────
          Row(
            children: [
              Icon(Icons.location_on_outlined, color: accent, size: 18),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  widget.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // ── Botão GPS (mobile: full-width, desktop: inline no Row) ──
          if (!isWide) ...[
            _GpsButton(
              loading: _loadingGps,
              onTap: _captureGps,
              accentColor: accent,
              fullWidth: true,
            ),
            const SizedBox(height: 12),
          ],

          // ── Campos de coordenadas ───────────────────────────────────
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: DmsCoordField(
                    controller: widget.latController,
                    label: 'Latitude (Y)',
                    hint: '-1.486788',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DmsCoordField(
                    controller: widget.lngController,
                    label: 'Longitude (X)',
                    hint: '-48.502400',
                  ),
                ),
                const SizedBox(width: 12),
                // GPS button inline no desktop
                Padding(
                  padding: const EdgeInsets.only(top: 22),
                  child: _GpsButton(
                    loading: _loadingGps,
                    onTap: _captureGps,
                    accentColor: accent,
                    fullWidth: false,
                  ),
                ),
              ],
            )
          else
            // Mobile: empilhados
            Column(
              children: [
                DmsCoordField(
                  controller: widget.latController,
                  label: 'Latitude (Y)',
                  hint: '-1.486788',
                ),
                const SizedBox(height: 10),
                DmsCoordField(
                  controller: widget.lngController,
                  label: 'Longitude (X)',
                  hint: '-48.502400',
                ),
              ],
            ),

          // ── Erro GPS ───────────────────────────────────────────────
          if (_gpsError != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber_rounded,
                      color: Colors.orange, size: 14),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      _gpsError!,
                      style: const TextStyle(
                          color: Colors.orange,
                          fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Botão de captura GPS com indicador de carregamento.
class _GpsButton extends StatelessWidget {
  final bool loading;
  final VoidCallback onTap;
  final Color accentColor;
  final bool fullWidth;

  const _GpsButton({
    required this.loading,
    required this.onTap,
    required this.accentColor,
    required this.fullWidth,
  });

  @override
  Widget build(BuildContext context) {
    final btn = FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: accentColor,
        foregroundColor: Colors.white,
        minimumSize: fullWidth
            ? const Size(double.infinity, 48) // full-width mobile
            : const Size(52, 48),             // compacto desktop
        padding: fullWidth
            ? const EdgeInsets.symmetric(horizontal: 20, vertical: 12)
            : const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: loading ? null : onTap,
      icon: loading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : const Icon(Icons.gps_fixed, size: 18),
      label: fullWidth
          ? const Text(
              'CAPTURAR LOCALIZAÇÃO ATUAL',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            )
          : const Text('GPS',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
    );

    return btn;
  }
}
