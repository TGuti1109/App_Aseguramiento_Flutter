import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/common.dart';

Future<void> showContactoModal(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _ContactoModal(),
  );
}

class _ContactoModal extends StatefulWidget {
  const _ContactoModal();

  @override
  State<_ContactoModal> createState() => _ContactoModalState();
}

class _ContactoModalState extends State<_ContactoModal> {
  final _formKey = GlobalKey<FormState>();
  final _direccion = TextEditingController();
  final _telefono = TextEditingController();
  final _celular = TextEditingController();
  final _correo = TextEditingController();
  bool _adjunto = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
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
                          Text('Actualizar datos de contacto',
                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: p.ink900)),
                          const HuBadge('HU-001'),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'No se edita tu información existente: se agrega un nuevo registro, '
                  'con fuente "APP de Aseguramiento" e IP de origen.',
                  style: TextStyle(fontSize: 11.5, color: p.ink500, height: 1.5),
                ),
                const SizedBox(height: 16),
                _Field(
                  label: 'Dirección',
                  required: true,
                  controller: _direccion,
                  hint: 'Cra 65 #98-30',
                ),
                _Field(
                  label: 'Teléfono fijo',
                  hlp: '(opcional)',
                  controller: _telefono,
                  hint: '(604) 000 0000',
                ),
                _Field(
                  label: 'Teléfono móvil',
                  required: true,
                  controller: _celular,
                  hint: '300 000 0000',
                ),
                _Field(
                  label: 'Correo electrónico',
                  required: true,
                  controller: _correo,
                  hint: 'nombre@correo.com',
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Ingresa un correo válido.';
                    if (!v.contains('@')) return 'Ingresa un correo válido.';
                    return null;
                  },
                ),
                const SizedBox(height: 6),
                Text('Documento de identidad (opcional, ambos lados)',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                const SizedBox(height: 6),
                InkWell(
                  onTap: () => setState(() => _adjunto = true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: p.line, style: BorderStyle.solid),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.upload_outlined, size: 16, color: p.ink500),
                        const SizedBox(width: 8),
                        Text(_adjunto ? 'Archivo adjuntado ✓' : 'Adjuntar imágenes',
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
                          .showSnackBar(const SnackBar(content: Text('Datos de contacto actualizados')));
                    }
                  },
                  child: const Text('Guardar actualización'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final String? hlp;
  final bool required;
  final TextEditingController controller;
  final String hint;
  final String? Function(String?)? validator;

  const _Field({
    required this.label,
    this.hlp,
    this.required = false,
    required this.controller,
    required this.hint,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700),
              children: [
                TextSpan(text: label),
                if (required) const TextSpan(text: ' *', style: TextStyle(color: AppColors.red600)),
                if (hlp != null)
                  TextSpan(text: ' $hlp', style: TextStyle(color: p.ink300, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(height: 5),
          TextFormField(
            controller: controller,
            decoration: InputDecoration(hintText: hint),
            validator: validator ??
                (required
                    ? (v) => (v == null || v.isEmpty) ? 'Este campo es obligatorio.' : null
                    : null),
          ),
        ],
      ),
    );
  }
}
