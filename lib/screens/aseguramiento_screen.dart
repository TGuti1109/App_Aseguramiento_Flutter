import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/common.dart';
import '../modals/contacto_modal.dart';
import 'historico_screen.dart';

class AseguramientoScreen extends StatefulWidget {
  const AseguramientoScreen({super.key});

  @override
  State<AseguramientoScreen> createState() => _AseguramientoScreenState();
}

class _AseguramientoScreenState extends State<AseguramientoScreen> {
  bool _sinCredenciales = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      appBar: AppBar(
        title: Row(mainAxisSize: MainAxisSize.min, children: const [Text('Mi aseguramiento'), HuBadge('HU-001')]),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          SegmentedControl(
            options: const ['Con credenciales', 'Sin credenciales'],
            selectedIndex: _sinCredenciales ? 1 : 0,
            onChanged: (i) => setState(() => _sinCredenciales = i == 1),
          ),
          if (_sinCredenciales) ...[
            const SizedBox(height: 12),
            InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Consulta sin usuario: ingresa tus datos y verás tu información con nombre '
                    'y documento parcialmente ocultos, para que confirmes que el resultado es tuyo.',
                    style: TextStyle(fontSize: 11.5, color: p.ink500, height: 1.5),
                  ),
                  const SizedBox(height: 12),
                  Text('Tipo de documento',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                  const SizedBox(height: 5),
                  DropdownButtonFormField<String>(
                    initialValue: 'Cédula de ciudadanía',
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(value: 'Cédula de ciudadanía', child: Text('Cédula de ciudadanía', style: TextStyle(fontSize: 12.5))),
                      DropdownMenuItem(value: 'Tarjeta de identidad', child: Text('Tarjeta de identidad', style: TextStyle(fontSize: 12.5))),
                      DropdownMenuItem(value: 'Cédula de extranjería', child: Text('Cédula de extranjería', style: TextStyle(fontSize: 12.5))),
                    ],
                    onChanged: (_) {},
                  ),
                  const SizedBox(height: 12),
                  Text('Número de documento',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                  const SizedBox(height: 5),
                  TextFormField(decoration: const InputDecoration(hintText: '1035XXXXXX')),
                  const SizedBox(height: 12),
                  Text('Fecha de nacimiento',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
                  const SizedBox(height: 5),
                  TextFormField(
                    readOnly: true,
                    decoration: const InputDecoration(hintText: 'dd/mm/aaaa'),
                    onTap: () => showDatePicker(
                      context: context,
                      initialDate: DateTime(1990),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () => ScaffoldMessenger.of(context)
                        .showSnackBar(const SnackBar(content: Text('Consultando información…'))),
                    child: const Text('Consultar'),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          Row(children: const [SectionTitle('Afiliación al SGSSS'), Spacer(), HuBadge('HU-001')]),
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('Régimen Contributivo',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: p.ink900)),
                    ),
                    StatusChip.green('Activo', context),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Nueva EPS · afiliado desde 04/03/2021', style: TextStyle(fontSize: 12, color: p.ink500)),
                const SizedBox(height: 14),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 2.6,
                  children: [
                    _Kv('Municipio', 'Medellín'),
                    _Kv('Grupo poblacional', 'General'),
                    _Kv('Tipo afiliado', 'Cotizante'),
                    _Kv('Modalidad', 'Ordinaria'),
                  ],
                ),
                const SizedBox(height: 12),
                InfoCard(
                  accentColor: AppColors.green500,
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('IPS primaria: Clínica del Norte',
                                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5, color: p.ink900)),
                            Text('Cra 65 #98-30 · (604) 444 1122',
                                style: TextStyle(fontSize: 11, color: p.ink500)),
                          ],
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => ScaffoldMessenger.of(context)
                            .showSnackBar(const SnackBar(content: Text('Abriendo ubicación en el mapa…'))),
                        icon: const Icon(Icons.location_on_outlined, size: 15),
                        label: const Text('Mapa'),
                        style: OutlinedButton.styleFrom(minimumSize: const Size(0, 38), padding: const EdgeInsets.symmetric(horizontal: 12)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(children: const [SectionTitle('SISBÉN IV'), Spacer(), HuBadge('HU-001')]),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: InfoCard(
              padding: EdgeInsets.zero,
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: 14),
                childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                title: Text('Grupo B · Subgrupo B4',
                    style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: p.ink900)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StatusChip.blue('Puntaje 42.8', context),
                    const SizedBox(width: 4),
                    Icon(Icons.expand_more, color: p.ink500),
                  ],
                ),
                children: [
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 3.2,
                    children: [
                      _Kv('Ficha N°', '05001034215'),
                      _Kv('Fecha encuesta', '18/09/2024'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Integrantes de la ficha: Andrés Felipe (jefe de hogar), Marcela (cónyuge).',
                    style: TextStyle(fontSize: 11.5, color: p.ink700),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(children: const [SectionTitle('Listados censales'), Spacer(), HuBadge('HU-001')]),
          const EmptyMessage('El ciudadano no pertenece a ningún grupo de listado censal.'),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoricoScreen())),
            icon: const Icon(Icons.arrow_forward, size: 16),
            label: const Text('Ver histórico completo'),
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: () => showContactoModal(context),
            icon: const Icon(Icons.edit_outlined, size: 16),
            label: const Text('Actualizar mis datos de contacto'),
          ),
        ],
      ),
    );
  }
}

class _Kv extends StatelessWidget {
  final String label;
  final String value;
  const _Kv(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label.toUpperCase(),
            style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: p.ink500, letterSpacing: .3)),
        Text(value, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: p.ink900)),
      ],
    );
  }
}

