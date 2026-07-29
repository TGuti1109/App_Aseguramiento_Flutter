import 'package:flutter/material.dart';

enum HistoricoEstado { activo, finalizado, alerta }

/// Un registro dentro de una pestaña del Histórico (Afiliación, SISBÉN, Censal, Sin afil.).
class HistoricoItem {
  final String titulo;
  final String subtitulo;
  final HistoricoEstado estado;
  final IconData icon;

  const HistoricoItem({
    required this.titulo,
    required this.subtitulo,
    required this.estado,
    required this.icon,
  });
}
