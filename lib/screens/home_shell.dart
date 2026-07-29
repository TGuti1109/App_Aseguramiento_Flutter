import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'inicio_screen.dart';
import 'aseguramiento_screen.dart';
import 'tramites_screen.dart';
import 'solicitudes_screen.dart';
import 'notificaciones_screen.dart';

/// Contenedor con la navegación inferior de 5 pestañas (equivalente a .bottomnav)
/// y el drawer lateral. Histórico no vive aquí porque en el prototipo no es una
/// pestaña de la barra inferior: se llega por botón o por el menú lateral.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  void goToTab(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final screens = [
      InicioScreen(onNavigateTab: goToTab),
      const AseguramientoScreen(),
      TramitesScreen(onNavigateTab: goToTab),
      const SolicitudesScreen(),
      const NotificacionesScreen(),
    ];

    return Scaffold(
      drawer: const AppDrawer(),
      body: SafeArea(child: IndexedStack(index: _index, children: screens)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: goToTab,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Inicio'),
          NavigationDestination(
              icon: Icon(Icons.shield_outlined), selectedIcon: Icon(Icons.shield), label: 'Aseguramiento'),
          NavigationDestination(
              icon: Icon(Icons.assignment_outlined), selectedIcon: Icon(Icons.assignment), label: 'Trámites'),
          NavigationDestination(icon: Icon(Icons.inbox_outlined), selectedIcon: Icon(Icons.inbox), label: 'Solicitudes'),
          NavigationDestination(
              icon: Icon(Icons.notifications_outlined), selectedIcon: Icon(Icons.notifications), label: 'Alertas'),
        ],
      ),
    );
  }
}
