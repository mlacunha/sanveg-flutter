import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';

// Máscara ultra-simples para CNPJ sem plugins extras
class CnpjInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digitsValue = newValue.text.replaceAll(RegExp(r'\D'), '');
    var formattedValue = digitsValue;

    if (digitsValue.length > 14) {
      formattedValue = digitsValue.substring(0, 14);
    }

    if (formattedValue.length >= 3 && formattedValue.length <= 5) {
      formattedValue = '${formattedValue.substring(0, 2)}.${formattedValue.substring(2)}';
    } else if (formattedValue.length >= 6 && formattedValue.length <= 8) {
      formattedValue = '${formattedValue.substring(0, 2)}.${formattedValue.substring(2, 5)}.${formattedValue.substring(5)}';
    } else if (formattedValue.length >= 9 && formattedValue.length <= 12) {
      formattedValue = '${formattedValue.substring(0, 2)}.${formattedValue.substring(2, 5)}.${formattedValue.substring(5, 8)}/${formattedValue.substring(8)}';
    } else if (formattedValue.length >= 13) {
      formattedValue = '${formattedValue.substring(0, 2)}.${formattedValue.substring(2, 5)}.${formattedValue.substring(5, 8)}/${formattedValue.substring(8, 12)}-${formattedValue.substring(12, 14)}';
    }

    return TextEditingValue(
      text: formattedValue,
      selection: TextSelection.collapsed(offset: formattedValue.length),
    );
  }
}

class OrgaoFormScreen extends ConsumerStatefulWidget {
  final OrgaoEntity? orgaoToEdit;

  const OrgaoFormScreen({super.key, this.orgaoToEdit});

  @override
  ConsumerState<OrgaoFormScreen> createState() => _OrgaoFormScreenState();
}

class _OrgaoFormScreenState extends ConsumerState<OrgaoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _nome;
  late String _sigla;
  String? _cnpj;
  late String _uf;

  @override
  void initState() {
    super.initState();
    _nome = widget.orgaoToEdit?.nome ?? '';
    _sigla = widget.orgaoToEdit?.sigla ?? '';
    _cnpj = widget.orgaoToEdit?.cnpj;
    _uf = widget.orgaoToEdit?.uf ?? '';
  }

  void _save() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      final repo = ref.read(auxiliaresRepositoryProvider);
      
      final newOrgao = OrgaoEntity(
        id: widget.orgaoToEdit?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        nome: _nome,
        sigla: _sigla,
        uf: _uf.toUpperCase(),
        cnpj: _cnpj?.isEmpty == true ? null : _cnpj,
        ativo: widget.orgaoToEdit?.ativo ?? true,
      );

      await repo.saveOrgao(newOrgao);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Órgão salvo com sucesso')));
        context.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.orgaoToEdit == null ? 'Novo Órgão' : 'Editar Órgão'),
      ),
      drawer: isDesktop ? null : const Drawer(child: SidebarMenu()),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isDesktop) const SidebarMenu(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      initialValue: _nome,
                      decoration: const InputDecoration(labelText: 'Nome', border: OutlineInputBorder()),
                      validator: (v) => v!.isEmpty ? 'Campo obrigatório' : null,
                      onSaved: (v) => _nome = v!,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      initialValue: _sigla,
                      decoration: const InputDecoration(labelText: 'Sigla', border: OutlineInputBorder()),
                      validator: (v) => v!.isEmpty ? 'Campo obrigatório' : null,
                      onSaved: (v) => _sigla = v!,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      initialValue: _uf,
                      decoration: const InputDecoration(labelText: 'UF (Ex: SP, PA)', border: OutlineInputBorder()),
                      maxLength: 2,
                      textCapitalization: TextCapitalization.characters,
                      validator: (v) => v == null || v.length != 2 ? 'Digite 2 caracteres' : null,
                      onSaved: (v) => _uf = v!,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      initialValue: _cnpj,
                      keyboardType: TextInputType.number,
                      inputFormatters: [CnpjInputFormatter()],
                      decoration: const InputDecoration(labelText: 'CNPJ', border: OutlineInputBorder(), hintText: '00.000.000/0000-00'),
                      validator: (v) {
                         if (v != null && v.isNotEmpty && v.length < 18) {
                            return 'CNPJ incompleto';
                         }
                         return null;
                      },
                      onSaved: (v) => _cnpj = v,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
                      onPressed: _save,
                      child: const Text('SALVAR'),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
