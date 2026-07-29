enum SolicitudEstado { abierta, gestion, subsanacion, cerrada }

extension SolicitudEstadoLabel on SolicitudEstado {
  String get label => switch (this) {
        SolicitudEstado.abierta => 'Abierta',
        SolicitudEstado.gestion => 'En gestión',
        SolicitudEstado.subsanacion => 'Subsanación',
        SolicitudEstado.cerrada => 'Cerrada',
      };
}

/// Filtro de la pantalla "Mis solicitudes" (incluye la opción "Todas").
enum SolicitudFiltro { todas, abierta, gestion, subsanacion, cerrada }

extension SolicitudFiltroLabel on SolicitudFiltro {
  String get label => switch (this) {
        SolicitudFiltro.todas => 'Todas',
        SolicitudFiltro.abierta => 'Abiertas',
        SolicitudFiltro.gestion => 'En gestión',
        SolicitudFiltro.subsanacion => 'Subsanación',
        SolicitudFiltro.cerrada => 'Cerradas',
      };
}

class Solicitud {
  final String radicado;
  final String descripcion;
  final String fecha;
  final SolicitudEstado estado;

  const Solicitud({
    required this.radicado,
    required this.descripcion,
    required this.fecha,
    required this.estado,
  });
}
