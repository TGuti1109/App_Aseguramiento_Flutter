import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/sample_data.dart';
import '../models/historico_item.dart';
import '../widgets/common.dart';

class HistoricoScreen extends StatefulWidget {
  const HistoricoScreen({super.key});

  @override
  State<HistoricoScreen> createState() => _HistoricoScreenState();
}

class _HistoricoScreenState extends State<HistoricoScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  DateTime _desde = DateTime(2017, 1, 1);
  DateTime _hasta = DateTime(2026, 7, 23);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool desde}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: desde ? _desde : _hasta,
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        if (desde) {
          _desde = picked;
        } else {
          _hasta = picked;
        }
      });
    }
  }

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Row(mainAxisSize: MainAxisSize.min, children: const [Text('Histórico'), HuBadge('HU-012')]),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _DateField(label: 'Desde', value: _fmt(_desde), onTap: () => _pickDate(desde: true)),
                const SizedBox(height: 10),
                _DateField(label: 'Hasta', value: _fmt(_hasta), onTap: () => _pickDate(desde: false)),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Histórico filtrado por el rango seleccionado'))),
                  icon: const Icon(Icons.search, size: 16),
                  label: const Text('Buscar'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TabBar(
            controller: _tabController,
            isScrollable: true,
            labelColor: AppColors.green700,
            unselectedLabelColor: p.ink500,
            indicatorColor: AppColors.green600,
            labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            tabs: const [
              Tab(text: 'Afiliación'),
              Tab(text: 'SISBÉN'),
              Tab(text: 'Censal'),
              Tab(text: 'Sin afil.'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _HistoricoList(items: SampleData.historicoAfiliacion),
                _HistoricoList(items: SampleData.historicoSisben),
                _HistoricoList(items: SampleData.historicoCensal),
                _HistoricoList(items: SampleData.historicoSinAfiliacion),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  const _DateField({required this.label, required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: p.ink700)),
        const SizedBox(height: 5),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(11),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: p.page,
              border: Border.all(color: p.line),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Row(
              children: [
                Expanded(child: Text(value, style: TextStyle(fontSize: 13, color: p.ink900))),
                Icon(Icons.calendar_today_outlined, size: 15, color: p.ink500),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HistoricoList extends StatelessWidget {
  final List<HistoricoItem> items;
  const _HistoricoList({required this.items});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        InfoCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: Column(
            children: items.map((item) {
              final Color bg;
              final Color fg;
              switch (item.estado) {
                case HistoricoEstado.activo:
                  bg = p.green100;
                  fg = AppColors.green800;
                  break;
                case HistoricoEstado.alerta:
                  bg = p.amber100;
                  fg = AppColors.amber600;
                  break;
                case HistoricoEstado.finalizado:
                  bg = p.line;
                  fg = p.ink500;
                  break;
              }
              return ListItemTile(
                icon: item.icon,
                iconBg: bg,
                iconFg: fg,
                title: item.titulo,
                subtitle: item.subtitulo,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
