import 'package:flutter/material.dart';
import '../models/historico_item.dart';
import '../models/notificacion.dart';
import '../models/solicitud.dart';

/// Datos de ejemplo, calcados 1:1 del prototipo HTML navegable, para que la app
/// se vea con volumen real de información (útil para demos y pruebas de UI).
class SampleData {
  SampleData._();

  static const historicoAfiliacion = <HistoricoItem>[
    HistoricoItem(
      titulo: 'Nueva EPS · Contributivo',
      subtitulo: 'Activo · 04/03/2021 — actual',
      estado: HistoricoEstado.activo,
      icon: Icons.check,
    ),
    HistoricoItem(
      titulo: 'Savia Salud · Subsidiado',
      subtitulo: 'Finalizado · 12/01/2018 — 03/03/2021',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
    HistoricoItem(
      titulo: 'Comfama EPS-S · Subsidiado',
      subtitulo: 'Finalizado · 15/08/2014 — 19/06/2017',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
    HistoricoItem(
      titulo: 'Coosalud EPS-S · Subsidiado',
      subtitulo: 'Finalizado · 02/02/2010 — 14/08/2014',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
    HistoricoItem(
      titulo: 'Cajanal EPS-S · Subsidiado',
      subtitulo: 'Finalizado · 20/06/2005 — 14/08/2008',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
  ];

  static const historicoSisben = <HistoricoItem>[
    HistoricoItem(
      titulo: 'Grupo B · Subgrupo B4 · 42.8 pts',
      subtitulo: 'Encuesta 18/09/2024 — vigente',
      estado: HistoricoEstado.activo,
      icon: Icons.check,
    ),
    HistoricoItem(
      titulo: 'Grupo C · Subgrupo C2 · 51.4 pts',
      subtitulo: 'Encuesta 03/05/2019 — 17/09/2024',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
    HistoricoItem(
      titulo: 'Grupo C · Subgrupo C3 · 54.6 pts',
      subtitulo: 'Encuesta 22/11/2015 — 02/05/2019',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
    HistoricoItem(
      titulo: 'Nivel 2 · Metodología anterior',
      subtitulo: 'Encuesta 10/07/2009 — 21/11/2015',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
    HistoricoItem(
      titulo: 'Ficha inicial sin clasificar',
      subtitulo: 'Encuesta 15/03/2005 — 09/07/2009',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
  ];

  static const historicoCensal = <HistoricoItem>[
    HistoricoItem(
      titulo: 'Comunidad indígena Emberá Chamí',
      subtitulo: 'Activo · 05/06/2023 — actual',
      estado: HistoricoEstado.activo,
      icon: Icons.check,
    ),
    HistoricoItem(
      titulo: 'Población migrante',
      subtitulo: 'Retirado · 10/02/2020 — 22/11/2022 · causal: novedad reportada',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
    HistoricoItem(
      titulo: 'Población migrante',
      subtitulo: 'Retirado · 14/03/2016 — 09/02/2020 · causal: cambio de condición',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
    HistoricoItem(
      titulo: 'Población migrante',
      subtitulo: 'Retirado · 05/01/2014 — 13/03/2016 · causal: regularización migratoria',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
    HistoricoItem(
      titulo: 'Comunidad Rrom (gitana)',
      subtitulo: 'Retirado · 22/08/2011 — 04/01/2014 · causal: cambio de domicilio',
      estado: HistoricoEstado.finalizado,
      icon: Icons.access_time,
    ),
  ];

  static const historicoSinAfiliacion = <HistoricoItem>[
    HistoricoItem(
      titulo: 'Periodo sin afiliación',
      subtitulo: '20/06/2017 — 11/01/2018',
      estado: HistoricoEstado.alerta,
      icon: Icons.warning_amber_rounded,
    ),
    HistoricoItem(
      titulo: 'Periodo sin afiliación',
      subtitulo: '15/08/2008 — 01/02/2010',
      estado: HistoricoEstado.alerta,
      icon: Icons.warning_amber_rounded,
    ),
    HistoricoItem(
      titulo: 'Periodo sin afiliación',
      subtitulo: '15/11/2004 — 19/06/2005',
      estado: HistoricoEstado.alerta,
      icon: Icons.warning_amber_rounded,
    ),
    HistoricoItem(
      titulo: 'Periodo sin afiliación',
      subtitulo: '12/06/2003 — 14/11/2004',
      estado: HistoricoEstado.alerta,
      icon: Icons.warning_amber_rounded,
    ),
    HistoricoItem(
      titulo: 'Sin registro de afiliación desde nacimiento',
      subtitulo: '15/09/2001 — 11/06/2003',
      estado: HistoricoEstado.alerta,
      icon: Icons.warning_amber_rounded,
    ),
  ];

  static const solicitudes = <Solicitud>[
    Solicitud(
      radicado: '#2026-00456',
      descripcion: 'Traslado entre EPS',
      fecha: '14/07/2026',
      estado: SolicitudEstado.gestion,
    ),
    Solicitud(
      radicado: '#2026-00398',
      descripcion: 'Afiliación al SGSSS',
      fecha: '02/06/2026',
      estado: SolicitudEstado.subsanacion,
    ),
    Solicitud(
      radicado: '#2026-00212',
      descripcion: 'Otras solicitudes',
      fecha: '10/03/2026',
      estado: SolicitudEstado.cerrada,
    ),
    Solicitud(
      radicado: '#2026-00470',
      descripcion: 'Movilidad contributivo → subsidiado',
      fecha: '20/07/2026',
      estado: SolicitudEstado.abierta,
    ),
    Solicitud(
      radicado: '#2026-00512',
      descripcion: 'Actualización de datos de contacto',
      fecha: '25/07/2026',
      estado: SolicitudEstado.abierta,
    ),
    Solicitud(
      radicado: '#2026-00340',
      descripcion: 'Traslado entre EPS',
      fecha: '18/02/2026',
      estado: SolicitudEstado.cerrada,
    ),
  ];

  static List<Notificacion> buildNoLeidas() => [
        Notificacion(
          titulo: 'No cuentas con afiliación activa',
          subtitulo: 'Descarga la guía de afiliación · hoy',
          icon: Icons.warning_amber_rounded,
          tono: NotifTono.rojo,
        ),
        Notificacion(
          titulo: 'Solicitud #2026-00456 aprobada',
          subtitulo: 'Ya puedes hacerle seguimiento · ayer',
          icon: Icons.check,
          tono: NotifTono.verde,
        ),
        Notificacion(
          titulo: 'Solicitud #2026-00398 requiere subsanación',
          subtitulo: 'Adjunta el documento faltante · hace 2 días',
          icon: Icons.warning_amber_rounded,
          tono: NotifTono.ambar,
        ),
        Notificacion(
          titulo: 'Recordatorio: actualiza tus datos de contacto',
          subtitulo: 'Última actualización hace 8 meses · hace 3 días',
          icon: Icons.info_outline,
          tono: NotifTono.azul,
        ),
        Notificacion(
          titulo: 'Nueva funcionalidad: seguimiento en tiempo real',
          subtitulo: 'Ya disponible en Mis solicitudes · hace 4 días',
          icon: Icons.notifications,
          tono: NotifTono.verde,
        ),
      ];

  static List<Notificacion> buildAnteriores() => [
        Notificacion(
          titulo: 'Nueva orientación disponible',
          subtitulo: 'Traslado entre EPS · hace 5 días',
          icon: Icons.description_outlined,
          tono: NotifTono.azul,
          leida: true,
        ),
        Notificacion(
          titulo: 'Solicitud #2026-00212 cerrada exitosamente',
          subtitulo: 'Otras solicitudes · hace 19 días',
          icon: Icons.check,
          tono: NotifTono.verde,
          leida: true,
        ),
        Notificacion(
          titulo: 'Cambio de régimen aprobado',
          subtitulo: 'Contributivo → Subsidiado · hace 1 mes',
          icon: Icons.check,
          tono: NotifTono.verde,
          leida: true,
        ),
        Notificacion(
          titulo: 'Actualización de la app disponible',
          subtitulo: 'Nuevas mejoras de rendimiento · hace 1 mes',
          icon: Icons.info_outline,
          tono: NotifTono.neutro,
          leida: true,
        ),
        Notificacion(
          titulo: 'Bienvenido a la nueva APP de Aseguramiento',
          subtitulo: 'SIISMED · hace 2 meses',
          icon: Icons.shield_outlined,
          tono: NotifTono.neutro,
          leida: true,
        ),
      ];
}
