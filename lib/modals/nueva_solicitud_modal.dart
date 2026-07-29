import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/common.dart';

const _tiposSolicitud = <String>[
  'Afiliación al sistema general de salud',
  'Movilidad contributivo → subsidiado',
  'Traslado entre EPS',
  'Otras solicitudes',
];

Future<void> showNuevaSolicitudModal(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _NuevaSolicitudModal(),
  );
}

class _NuevaSolicitudModal extends StatefulWidget {
  const _NuevaSolicitudModal();

  @override
  State<_NuevaSolicitudModal> createState() => _NuevaSolicitudModalState();
}

class _NuevaSolicitudModalState extends State<_NuevaSolicitudModal> {
  final _formKey = GlobalKey<FormState>();
  String _tipo = _tiposSolicitud.first;
  final _otraSolicitud = TextEditingController();
  final _descripcion = TextEditingController();
  bool _adjunto = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final esOtra = _tipo == 'Otras solicitudes';
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.85,
        maxChildSize: 0.95,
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
                          Text('Nueva solicitud',
                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: p.ink900)),
                          const HuBadge('HU-016'),
                        ],
                      ),
                    ),
                    IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
                  ],
                ),
                const SizedBox(height: 16),
                Text('Tipo de solicitud *',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                const SizedBox(height: 5),
                DropdownButtonFormField<String>(
                  initialValue: _tipo,
                  isExpanded: true,
                  items: _tiposSolicitud
                      .map((t) => DropdownMenuItem(value: t, child: Text(t, style: const TextStyle(fontSize: 12.5))))
                      .toList(),
                  onChanged: (v) => setState(() => _tipo = v!),
                ),
                if (esOtra) ...[
                  const SizedBox(height: 12),
                  Text('Especifique el tipo de solicitud *',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                  const SizedBox(height: 5),
                  TextFormField(
                    controller: _otraSolicitud,
                    decoration: const InputDecoration(hintText: 'Describe brevemente el motivo'),
                    validator: (v) => (v == null || v.isEmpty) ? 'Este campo es obligatorio.' : null,
                  ),
                ],
                const SizedBox(height: 12),
                Text('Tipo y número de documento',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                const SizedBox(height: 5),
                TextFormField(
                  enabled: false,
                  initialValue: 'CC · 1035**** (autodiligenciado desde Persona Salud)',
                  style: TextStyle(color: p.ink500, fontSize: 12),
                ),
                const SizedBox(height: 12),
                Text('Descripción de la solicitud *',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                const SizedBox(height: 5),
                TextFormField(
                  controller: _descripcion,
                  maxLines: 4,
                  decoration: const InputDecoration(hintText: 'Describe tu solicitud...'),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Cuéntanos brevemente qué necesitas.' : null,
                ),
                const SizedBox(height: 12),
                Text('Anexos (opcional, máx. 2 MB)',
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
                        Text(_adjunto ? 'Soporte adjuntado ✓' : 'Adjuntar soportes',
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
                          .showSnackBar(const SnackBar(content: Text('Solicitud radicada correctamente')));
                    }
                  },
                  child: const Text('Radicar solicitud'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
