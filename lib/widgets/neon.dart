import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme.dart';

/// A rounded, bordered surface that can be tapped. The base of most UI.
class NeonBox extends StatelessWidget {
  const NeonBox({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.color = Neon.surface,
    this.borderColor = Neon.line,
    this.borderWidth = 1,
    this.radius = 18,
    this.glow,
    this.padding,
    this.width,
    this.height,
    this.semanticLabel,
    this.selected,
    this.dashed = false,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Color color;
  final Color borderColor;
  final double borderWidth;
  final double radius;
  final List<BoxShadow>? glow;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final String? semanticLabel;
  final bool? selected;
  final bool dashed;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: dashed
          ? BorderSide.none
          : BorderSide(color: borderColor, width: borderWidth),
    );
    Widget content = Padding(padding: padding ?? EdgeInsets.zero, child: child);
    if (onTap != null || onLongPress != null) {
      content = InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        customBorder: shape,
        child: content,
      );
    }
    Widget box = Material(
      color: color,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: content,
    );
    if (dashed) {
      box = CustomPaint(
        foregroundPainter: _DashedBorderPainter(borderColor, radius),
        child: box,
      );
    }
    box = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: glow,
      ),
      child: box,
    );
    if (semanticLabel != null || onTap != null) {
      box = Semantics(
        button: onTap != null,
        label: semanticLabel,
        selected: selected,
        container: true,
        excludeSemantics: semanticLabel != null,
        child: box,
      );
    }
    return box;
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter(this.color, this.radius);
  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          Radius.circular(radius),
        ).deflate(0.75),
      );
    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + 5), paint);
        d += 9;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter old) =>
      old.color != color || old.radius != radius;
}

/// A card section, as used for the progress, streak and chart blocks.
class NeonCard extends StatelessWidget {
  const NeonCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 24,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) =>
      NeonBox(radius: radius, padding: padding, child: child);
}

/// A round 44px icon button.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    required this.label,
    this.size = 44,
    this.iconSize = 20,
    this.color = Neon.surface,
    this.borderColor = Neon.line,
    this.iconColor = Neon.text,
    this.glow,
    this.borderWidth = 1,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final String label;
  final double size;
  final double iconSize;
  final Color color;
  final Color borderColor;
  final Color iconColor;
  final List<BoxShadow>? glow;
  final double borderWidth;

  @override
  Widget build(BuildContext context) => NeonBox(
    width: size,
    height: size,
    radius: size / 2,
    color: color,
    borderColor: borderColor,
    borderWidth: borderWidth,
    glow: glow,
    onTap: onTap,
    semanticLabel: label,
    child: Center(
      child: Icon(
        icon,
        size: iconSize,
        color: onTap == null ? Neon.line3 : iconColor,
      ),
    ),
  );
}

/// The big lime call-to-action button.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final enabled = onPressed != null;
    return NeonBox(
      height: 56,
      radius: 18,
      color: enabled ? accent : Neon.surface2,
      borderColor: enabled ? accent : Neon.line,
      glow: enabled ? neonGlow(accent, blur: 24, alpha: 0.4) : null,
      onTap: onPressed,
      semanticLabel: label,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: AppFonts.display(
              size: 17,
              color: enabled ? Neon.bg : Neon.muted,
            ),
          ),
        ),
      ),
    );
  }
}

/// A pill chip that can be selected (units, categories, filters).
class NeonChip extends StatelessWidget {
  const NeonChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.color,
    this.height = 44,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Color? color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.primary;
    return NeonBox(
      height: height,
      radius: height / 2,
      borderWidth: 1.5,
      color: selected ? c.withValues(alpha: 0.14) : Neon.surface,
      borderColor: selected ? c : Neon.line,
      onTap: onTap,
      selected: selected,
      semanticLabel: label,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        widthFactor: 1,
        child: Text(
          label,
          style: AppFonts.body(
            size: height < 40 ? 13 : 14,
            weight: FontWeight.w600,
            color: selected ? c : Neon.muted,
          ),
        ),
      ),
    );
  }
}

/// A two-or-more option segmented control.
class NeonSegmented extends StatelessWidget {
  const NeonSegmented({
    super.key,
    required this.labels,
    required this.selected,
    required this.onChanged,
    this.icons,
    this.selectedColors,
    this.height = 48,
    this.selectedFg,
  });

  final List<String> labels;
  final List<IconData>? icons;
  final int selected;
  final ValueChanged<int> onChanged;

  /// Per-option highlight colour. Defaults to the accent.
  final List<Color>? selectedColors;
  final Color? selectedFg;
  final double height;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Neon.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Neon.line),
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(
              child: NeonBox(
                height: height,
                radius: 14,
                borderWidth: 0,
                borderColor: Colors.transparent,
                color: i == selected
                    ? (selectedColors?[i] ?? accent)
                    : Colors.transparent,
                onTap: () => onChanged(i),
                selected: i == selected,
                semanticLabel: labels[i],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icons != null) ...[
                      Icon(
                        icons![i],
                        size: 18,
                        color: i == selected
                            ? (selectedFg ?? Neon.bg)
                            : Neon.muted,
                      ),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: Text(
                        labels[i],
                        overflow: TextOverflow.ellipsis,
                        style: AppFonts.display(
                          size: 15,
                          weight: FontWeight.w600,
                          color: i == selected
                              ? (selectedFg ?? Neon.bg)
                              : Neon.muted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Neon on/off switch.
class NeonSwitch extends StatelessWidget {
  const NeonSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Semantics(
      toggled: value,
      label: label,
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onChanged(!value),
        child: SizedBox(
          width: 52,
          height: 44,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 52,
              height: 30,
              padding: const EdgeInsets.all(3),
              alignment: value
                  ? AlignmentDirectional.centerEnd
                  : AlignmentDirectional.centerStart,
              decoration: BoxDecoration(
                color: value ? accent : Neon.line2,
                borderRadius: BorderRadius.circular(15),
                boxShadow: value
                    ? neonGlow(accent, blur: 12, alpha: 0.45)
                    : null,
              ),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: value ? Neon.bg : Neon.text,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Header for the four "New habit" steps: back/close, step count, bar.
class StepHeader extends StatelessWidget {
  const StepHeader({
    super.key,
    required this.step,
    required this.total,
    required this.onBack,
    this.close = false,
  });

  final int step;
  final int total;
  final VoidCallback onBack;
  final bool close;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleIconButton(
              icon: close ? Icons.close_rounded : Icons.chevron_left_rounded,
              label: close ? context.l10n.close : context.l10n.back,
              onTap: onBack,
            ),
            Text(
              context.l10n.stepOf(step: step, total: total),
              style: AppFonts.body(
                size: 13,
                weight: FontWeight.w600,
                color: Neon.muted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ExcludeSemantics(
          child: Row(
            children: [
              for (var i = 1; i <= total; i++) ...[
                if (i > 1) const SizedBox(width: 6),
                Expanded(
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: i <= step ? accent : Neon.line,
                      borderRadius: BorderRadius.circular(2),
                      boxShadow: i == step
                          ? neonGlow(accent, blur: 10, alpha: 0.6)
                          : null,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Section label + child, with the design's spacing.
class Labeled extends StatelessWidget {
  const Labeled({
    super.key,
    required this.label,
    required this.child,
    this.trailing,
  });

  final String label;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        children: [
          Expanded(child: Text(label, style: AppFonts.label())),
          ?trailing,
        ],
      ),
      const SizedBox(height: 10),
      child,
    ],
  );
}

/// The glowing completion ring on Today.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.progress,
    required this.color,
    this.size = 68,
    this.stroke = 6,
    this.semanticLabel,
  });

  final double progress;
  final Color color;
  final double size;
  final double stroke;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticLabel,
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: progress.clamp(0, 1).toDouble()),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => CustomPaint(
        size: Size.square(size),
        painter: _RingPainter(v, color, stroke),
      ),
    ),
  );
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.progress, this.color, this.stroke);
  final double progress;
  final Color color;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = (math.min(size.width, size.height) - stroke) / 2;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = Neon.line
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    if (progress <= 0) return;
    final rect = Rect.fromCircle(center: c, radius: r);
    final sweep = 2 * math.pi * progress;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..color = color.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawArc(
      rect,
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.color != color;
}

/// Square tinted tile holding a habit icon.
class HabitIconTile extends StatelessWidget {
  const HabitIconTile({
    super.key,
    required this.icon,
    required this.color,
    this.size = 40,
    this.radius = 12,
    this.iconSize = 20,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double radius;
  final double iconSize;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(radius),
    ),
    child: Icon(icon, color: color, size: iconSize),
  );
}

/// Shows a short text prompt dialog and returns the entered text.
Future<String?> promptText(
  BuildContext context, {
  required String title,
  required String hint,
  String initial = '',
  String? action,
}) {
  final controller = TextEditingController(text: initial);
  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title, style: AppFonts.display(size: 20)),
      content: TextField(
        controller: controller,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(hintText: hint),
        onSubmitted: (v) => Navigator.pop(context, v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, controller.text),
          child: Text(action ?? context.l10n.add),
        ),
      ],
    ),
  );
}

Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title, style: AppFonts.display(size: 20)),
      content: Text(message, style: AppFonts.body(color: Neon.muted)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(context.l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(action),
        ),
      ],
    ),
  );
  return ok ?? false;
}
