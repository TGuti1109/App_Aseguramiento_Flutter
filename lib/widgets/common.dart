import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Título de una sección de pantalla, ej. "Accesos rápidos".
class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w800,
          letterSpacing: .3,
          color: context.palette.ink500,
        ),
      ),
    );
  }
}

/// Insignia pequeña "HU-00X" que referencia la historia de usuario de origen.
class HuBadge extends StatelessWidget {
  final String code;
  const HuBadge(this.code, {super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      margin: const EdgeInsets.only(left: 6),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: p.line,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        code,
        style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w800, color: p.ink500),
      ),
    );
  }
}

/// Chip de estado (Activo, Cerrada, En gestión...) con color semántico.
class StatusChip extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  const StatusChip({super.key, required this.label, required this.bg, required this.fg});

  factory StatusChip.green(String label, BuildContext context) =>
      StatusChip(label: label, bg: context.palette.green100, fg: AppColors.green800);
  factory StatusChip.blue(String label, BuildContext context) =>
      StatusChip(label: label, bg: context.palette.blue100, fg: AppColors.blue600);
  factory StatusChip.amber(String label, BuildContext context) =>
      StatusChip(label: label, bg: context.palette.amber100, fg: AppColors.amber600);
  factory StatusChip.gray(String label, BuildContext context) =>
      StatusChip(label: label, bg: context.palette.line, fg: context.palette.ink500);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: fg)),
    );
  }
}

/// Tarjeta base con el borde/fondo del prototipo (equivalente a .card).
class InfoCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? accentColor;

  const InfoCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.onTap,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor ?? p.line, width: accentColor != null ? 1.4 : 1),
      ),
      child: child,
    );
    if (onTap == null) return card;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: card,
    );
  }
}

/// Fila de lista con icono circular a la izquierda (usada en Histórico, Notificaciones,
/// actividad reciente...).
class ListItemTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconFg;
  final String title;
  final String subtitle;
  final bool titleMuted;
  final Widget? trailing;
  final VoidCallback? onTap;

  const ListItemTile({
    super.key,
    required this.icon,
    required this.iconBg,
    required this.iconFg,
    required this.title,
    required this.subtitle,
    this.titleMuted = false,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final content = Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(icon, size: 15, color: iconFg),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12.6,
                    fontWeight: titleMuted ? FontWeight.w600 : FontWeight.w800,
                    color: titleMuted ? p.ink500 : p.ink900,
                  ),
                ),
                const SizedBox(height: 1),
                Text(subtitle, style: TextStyle(fontSize: 11, color: p.ink500)),
              ],
            ),
          ),
          if (trailing != null) Padding(padding: const EdgeInsets.only(left: 8), child: trailing!),
        ],
      ),
    );
    if (onTap == null) return content;
    return InkWell(onTap: onTap, child: content);
  }
}

/// Control segmentado tipo iOS (equivalente a .seg / .seg-4).
class SegmentedControl extends StatelessWidget {
  final List<String> options;
  final int selectedIndex;
  final void Function(int) onChanged;
  const SegmentedControl({super.key, required this.options, required this.selectedIndex, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(color: p.line, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: List.generate(options.length, (i) {
          final selected = i == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: selected ? p.surface : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  boxShadow: selected
                      ? [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 2, offset: const Offset(0, 1))]
                      : null,
                ),
                child: Text(
                  options[i],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: selected ? AppColors.green700 : p.ink500,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Mensaje de estado vacío (equivalente a .empty-msg).
class EmptyMessage extends StatelessWidget {
  final String text;
  const EmptyMessage(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: p.amber100, borderRadius: BorderRadius.circular(12)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 16, color: AppColors.amber600),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 11.8, fontWeight: FontWeight.w600, color: AppColors.amber600, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
