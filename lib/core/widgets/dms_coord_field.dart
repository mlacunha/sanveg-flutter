import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Modo de entrada das coordenadas.
enum CoordInputMode { decimal, dms }

/// Converte Graus, Minutos e Segundos para Graus Decimais.
/// O sinal (negativo/positivo) é aplicado ao resultado final.
double? dmsToDecimal({
  required String graus,
  required String minutos,
  required String segundos,
  required bool negativo,
}) {
  final g = double.tryParse(graus.replaceAll(',', '.'));
  final m = double.tryParse(minutos.replaceAll(',', '.'));
  final s = double.tryParse(segundos.replaceAll(',', '.'));
  if (g == null || m == null || s == null) return null;
  final val = g.abs() + m / 60.0 + s / 3600.0;
  return negativo ? -val : val;
}

/// Formata um valor decimal de coordenada para D°M'S"
String decimalToDmsString(double decimal) {
  final abs = decimal.abs();
  final g = abs.truncate();
  final mFull = (abs - g) * 60;
  final m = mFull.truncate();
  final s = (mFull - m) * 60;
  return '$g°${m.toString().padLeft(2, '0')}\'${s.toStringAsFixed(1).padLeft(4, '0')}"';
}

/// Widget que permite ao usuário digitar coordenadas em modo Decimal
/// ou em modo DMS (Grau / Minuto / Segundo), com conversão automática entre eles.
///
/// [controller] - TextEditingController que sempre armazena o valor **decimal**.
/// [label]      - Label do campo (ex: "Latitude (Y)" ou "Longitude (X)").
/// [hint]       - Hint do campo decimal.
/// [onChanged]  - Callback com o valor decimal convertido (ou null).
class DmsCoordField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final void Function(double?)? onChanged;

  const DmsCoordField({
    super.key,
    required this.controller,
    required this.label,
    this.hint = 'Ex: -1.456789',
    this.onChanged,
  });

  @override
  State<DmsCoordField> createState() => _DmsCoordFieldState();
}

class _DmsCoordFieldState extends State<DmsCoordField> {
  CoordInputMode _mode = CoordInputMode.decimal;

  // Controladores DMS
  final _grausCtrl = TextEditingController();
  final _minCtrl = TextEditingController();
  final _segCtrl = TextEditingController();
  bool _negativo = false;

  @override
  void dispose() {
    _grausCtrl.dispose();
    _minCtrl.dispose();
    _segCtrl.dispose();
    super.dispose();
  }

  /// Ao trocar para DMS: converte o valor decimal atual → grau/min/seg
  void _switchToDms() {
    final val = double.tryParse(widget.controller.text.replaceAll(',', '.'));
    if (val != null) {
      final abs = val.abs();
      final g = abs.truncate();
      final mFull = (abs - g) * 60;
      final m = mFull.truncate();
      final s = (mFull - m) * 60;
      _negativo = val < 0;
      _grausCtrl.text = g.toString();
      _minCtrl.text = m.toString();
      _segCtrl.text = s.toStringAsFixed(4);
    } else {
      _negativo = false;
      _grausCtrl.clear();
      _minCtrl.clear();
      _segCtrl.clear();
    }
  }

  /// Ao trocar para Decimal: converte grau/min/seg → valor decimal
  void _switchToDecimal() {
    final decimal = dmsToDecimal(
      graus: _grausCtrl.text,
      minutos: _minCtrl.text,
      segundos: _segCtrl.text,
      negativo: _negativo,
    );
    if (decimal != null) {
      widget.controller.text = decimal.toStringAsFixed(6);
      widget.onChanged?.call(decimal);
    }
  }

  void _onDmsChanged() {
    final decimal = dmsToDecimal(
      graus: _grausCtrl.text,
      minutos: _minCtrl.text,
      segundos: _segCtrl.text,
      negativo: _negativo,
    );
    if (decimal != null) {
      widget.controller.text = decimal.toStringAsFixed(6);
      widget.onChanged?.call(decimal);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Cabeçalho com label e toggle de modo
        Row(
          children: [
            Expanded(
              child: Text(widget.label,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      )),
            ),
            // Toggle Decimal / DMS
            SegmentedButton<CoordInputMode>(
              style: SegmentedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                visualDensity: VisualDensity.compact,
              ),
              segments: const [
                ButtonSegment(
                  value: CoordInputMode.decimal,
                  label: Text('Decimal', style: TextStyle(fontSize: 11)),
                ),
                ButtonSegment(
                  value: CoordInputMode.dms,
                  label: Text('G°M\'S"', style: TextStyle(fontSize: 11)),
                ),
              ],
              selected: {_mode},
              onSelectionChanged: (sel) {
                final newMode = sel.first;
                setState(() {
                  if (newMode == CoordInputMode.dms) {
                    _switchToDms();
                  } else {
                    _switchToDecimal();
                  }
                  _mode = newMode;
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 6),

        // Campo Decimal (simples)
        if (_mode == CoordInputMode.decimal)
          TextField(
            controller: widget.controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[-0-9.,]')),
            ],
            decoration: InputDecoration(
              hintText: widget.hint,
              border: const OutlineInputBorder(),
              isDense: true,
            ),
            onChanged: (v) {
              widget.onChanged?.call(double.tryParse(v.replaceAll(',', '.')));
            },
          ),

        // Campos DMS
        if (_mode == CoordInputMode.dms)
          Row(
            children: [
              // Sinal +/-
              SizedBox(
                width: 52,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => setState(() {
                    _negativo = !_negativo;
                    _onDmsChanged();
                  }),
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(4),
                      color: _negativo ? Colors.red[50] : Colors.green[50],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _negativo ? '−' : '+',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: _negativo ? Colors.red[700] : Colors.green[700],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              // Graus
              Expanded(
                flex: 2,
                child: _dmsSubField(
                  controller: _grausCtrl,
                  suffix: '°',
                  hint: '0',
                  max: 180,
                ),
              ),
              const SizedBox(width: 4),
              // Minutos
              Expanded(
                flex: 2,
                child: _dmsSubField(
                  controller: _minCtrl,
                  suffix: "'",
                  hint: '0',
                  max: 59,
                ),
              ),
              const SizedBox(width: 4),
              // Segundos
              Expanded(
                flex: 3,
                child: _dmsSubField(
                  controller: _segCtrl,
                  suffix: '"',
                  hint: '0.000',
                  isDecimal: true,
                ),
              ),
            ],
          ),

        // Preview do valor decimal quando em modo DMS
        if (_mode == CoordInputMode.dms)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              'Decimal: ${widget.controller.text.isEmpty ? "—" : widget.controller.text}',
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            ),
          ),
      ],
    );
  }

  Widget _dmsSubField({
    required TextEditingController controller,
    required String suffix,
    required String hint,
    int? max,
    bool isDecimal = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: isDecimal),
      inputFormatters: [
        FilteringTextInputFormatter.allow(isDecimal ? RegExp(r'[0-9.,]') : RegExp(r'[0-9]')),
      ],
      decoration: InputDecoration(
        hintText: hint,
        suffixText: suffix,
        border: const OutlineInputBorder(),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      ),
      onChanged: (_) => setState(() => _onDmsChanged()),
    );
  }
}
