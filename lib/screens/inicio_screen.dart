import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/common.dart';
import 'historico_screen.dart';

class InicioScreen extends StatelessWidget {
  final void Function(int index) onNavigateTab;
  const InicioScreen({super.key, required this.onNavigateTab});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: p.green100, borderRadius: BorderRadius.circular(20)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.shield, size: 14, color: AppColors.green800),
              const SizedBox(width: 6),
              Text('Aseguramiento en Salud',
                  style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: AppColors.green800)),
            ],
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => onNavigateTab(4),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: p.green100,
                child: const Text('AF', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.green800)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hola, Andrés Felipe',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: p.ink900)),
                    Text('C.C. **** 7186 · Sesión SIISMED activa',
                        style: TextStyle(fontSize: 11.5, color: p.ink500)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(children: const [SectionTitle('Mi aseguramiento'), Spacer(), HuBadge('HU-001')]),
          InfoCard(
            accentColor: AppColors.green500,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Régimen Contributivo',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: p.ink900)),
                          Text('Nueva EPS · Medellín', style: TextStyle(fontSize: 12, color: p.ink500)),
                        ],
                      ),
                    ),
                    StatusChip.green('Activo', context),
                  ],
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: () => onNavigateTab(1),
                  icon: const Icon(Icons.arrow_forward, size: 15),
                  label: const Text('Ver detalle completo'),
                  style: TextButton.styleFrom(alignment: Alignment.centerLeft),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('Accesos rápidos'),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.5,
            children: [
              _QuickAccess(
                icon: Icons.assignment_outlined,
                label: 'Trámites y orientación',
                hu: 'HU-002',
                onTap: () => onNavigateTab(2),
              ),
              _QuickAccess(
                icon: Icons.inbox_outlined,
                label: 'Mis solicitudes',
                hu: 'HU-016',
                onTap: () => onNavigateTab(3),
              ),
              _QuickAccess(
                icon: Icons.access_time,
                label: 'Histórico',
                hu: 'HU-012',
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoricoScreen())),
              ),
              _QuickAccess(
                icon: Icons.notifications_outlined,
                label: 'Notificaciones',
                hu: 'HU-005',
                onTap: () => onNavigateTab(4),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const SectionTitle('Actividad reciente'),
          InfoCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
            child: Column(
              children: [
                ListItemTile(
                  icon: Icons.check,
                  iconBg: p.blue100,
                  iconFg: AppColors.blue600,
                  title: 'Solicitud #2026-00456 en gestión',
                  subtitle: 'Traslado entre EPS · hace 2 días',
                ),
                ListItemTile(
                  icon: Icons.edit,
                  iconBg: p.green100,
                  iconFg: AppColors.green800,
                  title: 'Actualizaste tus datos de contacto',
                  subtitle: 'Fuente: APP de Aseguramiento · hace 6 días',
                ),
                ListItemTile(
                  icon: Icons.warning_amber_rounded,
                  iconBg: p.amber100,
                  iconFg: AppColors.amber600,
                  title: 'Solicitud #2026-00398 requiere subsanación',
                  subtitle: 'Afiliación al SGSSS · hace 8 días',
                ),
                ListItemTile(
                  icon: Icons.check,
                  iconBg: p.green100,
                  iconFg: AppColors.green800,
                  title: 'Solicitud #2026-00212 cerrada',
                  subtitle: 'Otras solicitudes · hace 19 días',
                ),
                ListItemTile(
                  icon: Icons.access_time,
                  iconBg: p.line,
                  iconFg: p.ink500,
                  title: 'Consultaste tu histórico de afiliación',
                  subtitle: 'Módulo Histórico · hace 1 mes',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAccess extends StatelessWidget {
  final IconData icon;
  final String label;
  final String hu;
  final VoidCallback onTap;
  const _QuickAccess({required this.icon, required this.label, required this.hu, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return InfoCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.green700, size: 22),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(label,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: p.ink900), maxLines: 2),
              ),
            ],
          ),
          const SizedBox(height: 2),
          HuBadge(hu),
        ],
      ),
    );
  }
}
