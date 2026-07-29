import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../screens/historico_screen.dart';
import '../modals/contacto_modal.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: p.green100,
                    child: const Text('AF',
                        style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.green800)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Andrés Felipe Q.',
                            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: p.ink900)),
                        Text('C.C. **** 7186', style: TextStyle(fontSize: 11.5, color: p.ink500)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            _DrawerItem(
              icon: Icons.access_time,
              label: 'Histórico de aseguramiento',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoricoScreen()));
              },
            ),
            _DrawerItem(
              icon: Icons.edit_outlined,
              label: 'Actualizar datos de contacto',
              onTap: () {
                Navigator.pop(context);
                showContactoModal(context);
              },
            ),
            _DrawerItem(
              icon: Icons.help_outline,
              label: 'Ayuda y soporte',
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(content: Text('Abriendo ayuda y soporte…')));
              },
            ),
            _DrawerItem(
              icon: Icons.logout,
              label: 'Cerrar sesión',
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(content: Text('Sesión cerrada')));
              },
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Autenticado vía SIISMED · cookies jwt_token_SIISMED / user_SIISMED. '
                'Distrito de Medellín — Secretaría de Salud.',
                style: TextStyle(fontSize: 10.5, color: p.ink300, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _DrawerItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ListTile(
      leading: Icon(icon, color: p.ink700, size: 20),
      title: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: p.ink900)),
      onTap: onTap,
    );
  }
}
