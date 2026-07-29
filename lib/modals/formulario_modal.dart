import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/common.dart';

const _epsDestino = <String>['Nueva EPS', 'Sura', 'Sanitas'];

Future<void> showFormularioModal(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _FormularioModal(),
  );
}

class _FormularioModal extends StatefulWidget {
  const _FormularioModal();

  @override
  State<_FormularioModal> createState() => _FormularioModalState();
}

class _FormularioModalState extends State<_FormularioModal> {
  final _formKey = GlobalKey<FormState>();
  String _epsSeleccionada = _epsDestino.first;
  final _motivo = TextEditingController();
  bool _adjunto = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.75,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return Form(
            key: _formKey,
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Text('Traslado entre EPS',
                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: p.ink900)),
                          const HuBadge('HU-008'),
                        ],
                      ),
                    ),
                    IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
                  ],
                ),
                const SizedBox(height: 16),
                Text('EPS actual', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                const SizedBox(height: 5),
                TextFormField(
                  enabled: false,
                  initialValue: 'Savia Salud',
                  style: TextStyle(color: p.ink500, fontSize: 12),
                ),
                const SizedBox(height: 12),
                Text('EPS destino *', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                const SizedBox(height: 5),
                DropdownButtonFormField<String>(
                  initialValue: _epsSeleccionada,
                  isExpanded: true,
                  items: _epsDestino
                      .map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 12.5))))
                      .toList(),
                  onChanged: (v) => setState(() => _epsSeleccionada = v!),
                ),
                const SizedBox(height: 12),
                Text('Motivo del traslado *',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                const SizedBox(height: 5),
                TextFormField(
                  controller: _motivo,
                  maxLines: 3,
                  decoration: const InputDecoration(hintText: 'Ej. cambio de residencia'),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Cuéntanos el motivo del traslado.' : null,
                ),
                const SizedBox(height: 12),
                Text('Soporte de residencia (máx. 25 MB)',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                const SizedBox(height: 6),
                InkWell(
                  onTap: () => setState(() => _adjunto = true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: p.line),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.upload_outlined, size: 16, color: p.ink500),
                        const SizedBox(width: 8),
                        Text(_adjunto ? 'Archivo adjuntado ✓' : '.PDF / .JPG',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: p.ink500)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context)
                          .showSnackBar(const SnackBar(content: Text('Formulario enviado correctamente')));
                    }
                  },
                  child: const Text('Enviar formulario'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
