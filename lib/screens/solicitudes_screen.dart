import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/sample_data.dart';
import '../models/solicitud.dart';
import '../widgets/common.dart';
import '../modals/detalle_solicitud_modal.dart';
import '../modals/nueva_solicitud_modal.dart';

class SolicitudesScreen extends StatefulWidget {
  const SolicitudesScreen({super.key});

  @override
  State<SolicitudesScreen> createState() => _SolicitudesScreenState();
}

class _SolicitudesScreenState extends State<SolicitudesScreen> {
  SolicitudFiltro _filtro = SolicitudFiltro.todas;

  List<Solicitud> get _filtradas {
    if (_filtro == SolicitudFiltro.todas) return SampleData.solicitudes;
    final estado = SolicitudEstado.values.firstWhere((e) => e.name == _filtro.name);
    return SampleData.solicitudes.where((s) => s.estado == estado).toList();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final items = _filtradas;
    return Scaffold(
      appBar: AppBar(
        title: Row(mainAxisSize: MainAxisSize.min, children: const [Text('Mis solicitudes'), HuBadge('HU-016')]),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: _FilterDropdown(
              value: _filtro,
              onChanged: (f) => setState(() => _filtro = f),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Text('No tienes solicitudes en este estado.',
                        style: TextStyle(fontSize: 12, color: p.ink500)),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
                    children: items
                        .map((s) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: InfoCard(
                                onTap: () => showDetalleSolicitudModal(context),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(s.radicado,
                                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: p.ink900)),
                                          Text('${s.descripcion} · ${s.fecha}',
                                              style: TextStyle(fontSize: 11.5, color: p.ink500)),
                                        ],
                                      ),
                                    ),
                                    _estadoChip(context, s.estado),
                                  ],
                                ),
                              ),
                            ))
                        .toList(),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.green600,
        foregroundColor: AppColors.onGreen,
        onPressed: () => showNuevaSolicitudModal(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _estadoChip(BuildContext context, SolicitudEstado estado) {
    switch (estado) {
      case SolicitudEstado.gestion:
        return StatusChip.blue(estado.label, context);
      case SolicitudEstado.subsanacion:
        return StatusChip.amber(estado.label, context);
      case SolicitudEstado.cerrada:
        return StatusChip.green(estado.label, context);
      case SolicitudEstado.abierta:
        return StatusChip.gray(estado.label, context);
    }
  }
}

class _FilterDropdown extends StatelessWidget {
  final SolicitudFiltro value;
  final void Function(SolicitudFiltro) onChanged;
  const _FilterDropdown({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: p.surface,
        border: Border.all(color: p.line),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<SolicitudFiltro>(
          value: value,
          isExpanded: true,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          icon: const Padding(padding: EdgeInsets.only(right: 4), child: Icon(Icons.expand_more)),
          items: SolicitudFiltro.values
              .map((f) => DropdownMenuItem(
                    value: f,
                    child: Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: const BoxDecoration(color: AppColors.green600, shape: BoxShape.circle),
                        ),
                        Text(f.label, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: p.ink900)),
                      ],
                    ),
                  ))
              .toList(),
          onChanged: (f) => onChanged(f!),
        ),
      ),
    );
  }
}
