import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/sample_data.dart';
import '../models/notificacion.dart';
import '../widgets/common.dart';

class NotificacionesScreen extends StatefulWidget {
  const NotificacionesScreen({super.key});

  @override
  State<NotificacionesScreen> createState() => _NotificacionesScreenState();
}

class _NotificacionesScreenState extends State<NotificacionesScreen> {
  late List<Notificacion> _noLeidas;
  late List<Notificacion> _anteriores;

  @override
  void initState() {
    super.initState();
    _noLeidas = SampleData.buildNoLeidas();
    _anteriores = SampleData.buildAnteriores();
  }

  void _marcarLeida(Notificacion n) {
    setState(() {
      _noLeidas.remove(n);
      n.leida = true;
      _anteriores.insert(0, n);
    });
  }

  void _marcarTodasLeidas() {
    setState(() {
      for (final n in _noLeidas) {
        n.leida = true;
      }
      _anteriores.insertAll(0, _noLeidas);
      _noLeidas = [];
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Todas las notificaciones fueron marcadas como leídas')));
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      appBar: AppBar(
        title: Row(mainAxisSize: MainAxisSize.min, children: const [Text('Notificaciones'), HuBadge('HU-004/005')]),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all),
            tooltip: 'Marcar todas como leídas',
            onPressed: _noLeidas.isEmpty ? null : _marcarTodasLeidas,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          const SectionTitle('No leídas'),
          if (_noLeidas.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text('No tienes notificaciones nuevas.', style: TextStyle(fontSize: 12, color: p.ink500)),
            )
          else
            InfoCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
              child: Column(
                children: _noLeidas
                    .map((n) => ListItemTile(
                          icon: n.icon,
                          iconBg: n.bg(p),
                          iconFg: n.fg(p),
                          title: n.titulo,
                          subtitle: n.subtitulo,
                          onTap: () => _marcarLeida(n),
                          trailing: Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.only(top: 4),
                            decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                          ),
                        ))
                    .toList(),
              ),
            ),
          const SizedBox(height: 18),
          const SectionTitle('Anteriores'),
          InfoCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
            child: Column(
              children: _anteriores
                  .map((n) => ListItemTile(
                        icon: n.icon,
                        iconBg: n.bg(p),
                        iconFg: n.fg(p),
                        title: n.titulo,
                        subtitle: n.subtitulo,
                        titleMuted: true,
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
