import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Colores semánticos disponibles para el icono de una notificación,
/// resueltos contra la paleta activa (claro/oscuro) en tiempo de build.
enum NotifTono { rojo, verde, ambar, azul, neutro }

class Notificacion {
  final String titulo;
  final String subtitulo;
  final IconData icon;
  final NotifTono tono;
  bool leida;

  Notificacion({
    required this.titulo,
    required this.subtitulo,
    required this.icon,
    required this.tono,
    this.leida = false,
  });

  Color bg(AppPalette p) => switch (tono) {
        NotifTono.rojo => p.red100,
        NotifTono.verde => p.green100,
        NotifTono.ambar => p.amber100,
        NotifTono.azul => p.blue100,
        NotifTono.neutro => p.line,
      };

  Color fg(AppPalette p) => switch (tono) {
        NotifTono.rojo => AppColors.red600,
        NotifTono.verde => AppColors.green800,
        NotifTono.ambar => AppColors.amber600,
        NotifTono.azul => AppColors.blue600,
        NotifTono.neutro => p.ink500,
      };
}
