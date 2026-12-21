import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../logic/dates.dart';
import '../models/habit.dart';
import '../theme.dart';
import '../widgets/neon.dart';

/// What the quick-log sheet hands back.
sealed class QuickLogResult {
  const QuickLogResult();
}

/// Save [value] (and [note]) for the day.
class QuickLogSave extends QuickLogResult {
  const QuickLogSave(this.value, this.note);
  final double value;
  final String note;
}

/// Open the full log screen (live timer) instead.
class QuickLogOpenFull extends QuickLogResult {
  const QuickLogOpenFull();
}

/// Open the habit's options sheet (insights, timeline, edit...).
class QuickLogMore extends QuickLogResult {
  const QuickLogMore();
}

/// The half-height sheet for logging a count habit without leaving Today:
/// a stepper, quick-add chips, a number pad and a note.
Future<QuickLogResult?> showQuickLog(
  BuildContext context,
  Habit habit,
  DateTime day, {
  required bool isToday,
}) => showModalBottomSheet<QuickLogResult>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => QuickLogSheet(habit: habit, day: day, isToday: isToday),
);

/// Parses a typed amount. Accepts a comma as the decimal mark and ignores
/// spaces and thousands separators like "8,000" or "8 000". Where the comma
/// is the decimal mark ([decimalComma]), "8.000" is eight thousand too.
double? parseAmount(String text, {bool decimalComma = false}) {
  var t = text.trim().replaceAll(' ', '');
  if (t.isEmpty) return null;
  // "8,000" is eight thousand; "2,5" is two and a half.
  if (decimalComma && RegExp(r'^\d{1,3}(\.\d{3})+(,\d+)?$').hasMatch(t)) {
    t = t.replaceAll('.', '').replaceAll(',', '.');
  } else if (!decimalComma &&
      RegExp(r'^\d{1,3}(,\d{3})+(\.\d+)?$').hasMatch(t)) {
    t = t.replaceAll(',', '');
  } else {
    t = t.replaceAll(',', '.');
  }
  final v = double.tryParse(t);
  if (v == null || v.isNaN || v.isInfinite || v < 0) return null;
  return v;
}

class QuickLogSheet extends StatefulWidget {
  const QuickLogSheet({
    super.key,
    required this.habit,
    required this.day,
    required this.isToday,
  });

  final Habit habit;
  final DateTime day;
  final bool isToday;

  @override
  State<QuickLogSheet> createState() => _QuickLogSheetState();
}

class _QuickLogSheetState extends State<QuickLogSheet> {
  late double _value = widget.habit.valueOn(widget.day);
  final _amount = TextEditingController();
  late final _note = TextEditingController(
    text: widget.habit.notes[dayKey(widget.day)] ?? '',
  );

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  void _set(double v, {bool fromTyping = false}) {
    setState(() => _value = math.max(0, (v * 100).round() / 100));
    if (!fromTyping) _amount.clear();
    HapticFeedback.selectionClick();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final h = widget.habit;
    final c = h.color;
    final t = h.target;
    final hasTarget = t != null && t > 0;
    final left = hasTarget ? t - _value : 0.0;
    final inset = MediaQuery.viewInsetsOf(context).bottom;

    Widget chip(
      String text,
      String semantic,
      VoidCallback onTap, {
      bool strong = false,
    }) => Expanded(
      child: NeonBox(
        height: 44,
        radius: 12,
        color: strong ? c.withValues(alpha: 0.12) : Neon.surface,
        borderColor: strong ? c : Neon.line2,
        onTap: onTap,
        semanticLabel: semantic,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(
                text,
                style: AppFonts.display(
                  size: 14,
                  weight: FontWeight.w600,
                  color: strong ? c : Neon.text,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    final steps = [h.step, h.step * 2, h.step * 4];

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 16 + inset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                HabitIconTile(icon: h.icon, color: c),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        h.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppFonts.display(size: 20),
                      ),
                      Text(
                        widget.isToday
                            ? l10n.today
                            : l10n.shortDate(widget.day),
                        style: AppFonts.body(size: 13, color: Neon.muted),
                      ),
                    ],
                  ),
                ),
                if (hasTarget)
                  Text(
                    left > 0
                        ? l10n.amountToGo(amount: l10n.amount(left, h.unit))
                        : l10n.targetReached,
                    style: AppFonts.body(size: 13, color: Neon.muted),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                CircleIconButton(
                  icon: Icons.remove_rounded,
                  label: l10n.subtractAmount(
                    amount: l10n.amount(h.step, h.unit),
                  ),
                  size: 48,
                  color: Neon.surface2,
                  borderColor: Neon.line2,
                  onTap: _value <= 0 ? null : () => _set(_value - h.step),
                ),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          l10n.number(_value),
                          style: AppFonts.display(
                            size: 56,
                            height: 1,
                            letterSpacing: -2,
                            color: c,
                            shadows: [
                              Shadow(
                                color: c.withValues(alpha: 0.55),
                                blurRadius: 24,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          l10n.unit(h.unit),
                          style: AppFonts.display(
                            size: 18,
                            weight: FontWeight.w600,
                            color: Neon.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                CircleIconButton(
                  icon: Icons.add_rounded,
                  label: l10n.addAmount(amount: l10n.amount(h.step, h.unit)),
                  size: 48,
                  color: c.withValues(alpha: 0.14),
                  borderColor: c,
                  iconColor: c,
                  onTap: () => _set(_value + h.step),
                ),
              ],
            ),
            if (hasTarget) ...[
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: math.min(1, _value / t),
                  minHeight: 6,
                  backgroundColor: Neon.line,
                  color: c,
                ),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                for (final s in steps) ...[
                  chip(
                    l10n.plus(l10n.number(s)),
                    l10n.quickAddAmount(amount: l10n.amount(s, h.unit)),
                    () => _set(_value + s),
                  ),
                  const SizedBox(width: 8),
                ],
                if (hasTarget)
                  chip(
                    l10n.target,
                    l10n.fillToTarget(amount: l10n.amount(t, h.unit)),
                    () => _set(math.max(_value, t)),
                    strong: true,
                  )
                else
                  chip(l10n.clear, l10n.clearToZero, () => _set(0)),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('quick-log-amount'),
              controller: _amount,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textInputAction: TextInputAction.done,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9., ]')),
              ],
              style: AppFonts.body(size: 16),
              decoration: _field(l10n.typeAmount(unit: l10n.unit(h.unit))),
              onChanged: (s) {
                final v = parseAmount(s, decimalComma: l10n.decimalComma);
                if (v != null) _set(v, fromTyping: true);
              },
              onSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 8),
            TextField(
              key: const Key('quick-log-note'),
              controller: _note,
              textCapitalization: TextCapitalization.sentences,
              style: AppFonts.body(size: 16),
              decoration: _field(l10n.noteOptional),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      onPressed: () =>
                          Navigator.pop(context, const QuickLogOpenFull()),
                      icon: const Icon(Icons.timer_outlined, size: 18),
                      label: Text(l10n.timerAndMore),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, const QuickLogMore()),
                  child: Text(l10n.options),
                ),
              ],
            ),
            const SizedBox(height: 4),
            PrimaryButton(
              label: l10n.saveAmount(amount: l10n.amount(_value, h.unit)),
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }

  void _save() => Navigator.pop(context, QuickLogSave(_value, _note.text));

  InputDecoration _field(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: AppFonts.body(size: 16, color: Neon.muted),
    filled: true,
    fillColor: Neon.surface2,
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Neon.line),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
    ),
  );
}
