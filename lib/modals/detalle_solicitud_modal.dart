import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/common.dart';

Future<void> showDetalleSolicitudModal(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _DetalleSolicitudModal(),
  );
}

class _DetalleSolicitudModal extends StatefulWidget {
  const _DetalleSolicitudModal();

  @override
  State<_DetalleSolicitudModal> createState() => _DetalleSolicitudModalState();
}

class _DetalleSolicitudModalState extends State<_DetalleSolicitudModal> {
  bool _verAnexos = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return ListView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Text('Solicitud #2026-00456',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: p.ink900)),
                      const HuBadge('HU-016'),
                    ],
                  ),
                ),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            const SizedBox(height: 12),
            const _Stepper(steps: ['Abierta', 'En proceso', 'En gestión', 'Cerrada'], currentIndex: 2),
            const SizedBox(height: 16),
            InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Kv(label: 'Tipo', value: 'Traslado entre EPS'),
                  const SizedBox(height: 10),
                  _Kv(label: 'Radicado', value: '#2026-00456 · 14/07/2026'),
                  const SizedBox(height: 10),
                  _Kv(
                    label: 'Descripción',
                    value: 'Solicito traslado de Savia Salud a Nueva EPS por cambio de residencia.',
                    bold: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => setState(() => _verAnexos = !_verAnexos),
              icon: const Icon(Icons.description_outlined, size: 16),
              label: Text(_verAnexos ? 'Ocultar anexos' : 'Ver anexos'),
            ),
            if (_verAnexos) ...[
              const SizedBox(height: 10),
              ListItemTile(
                icon: Icons.description_outlined,
                iconBg: p.blue100,
                iconFg: AppColors.blue600,
                title: 'soporte_residencia.pdf',
                subtitle: '184 KB',
              ),
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(content: Text('Cargando seguimiento del radicado…')));
              },
              child: const Text('Ver respuesta / seguimiento'),
            ),
          ],
        );
      },
    );
  }
}

class _Kv extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  const _Kv({required this.label, required this.value, this.bold = false});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(),
            style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w800, color: p.ink500, letterSpacing: .3)),
        const SizedBox(height: 2),
        Text(value,
            style: TextStyle(
              fontSize: 12.5,
              color: p.ink900,
              fontWeight: bold ? FontWeight.w600 : FontWeight.w500,
            )),
      ],
    );
  }
}

class _Stepper extends StatelessWidget {
  final List<String> steps;
  final int currentIndex;
  const _Stepper({required this.steps, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      children: List.generate(steps.length, (i) {
        final done = i < currentIndex;
        final now = i == currentIndex;
        final color = (done || now) ? AppColors.green600 : p.line;
        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  if (i > 0) Expanded(child: Container(height: 2, color: color)),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: (done || now) ? AppColors.green600 : p.surface,
                      border: Border.all(color: color, width: 2),
                    ),
                  ),
                  if (i < steps.length - 1)
                    Expanded(
                      child: Container(
                        height: 2,
                        color: i + 1 <= currentIndex ? AppColors.green600 : p.line,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                steps[i],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: now ? FontWeight.w800 : FontWeight.w600,
                  color: now ? AppColors.green800 : p.ink500,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
