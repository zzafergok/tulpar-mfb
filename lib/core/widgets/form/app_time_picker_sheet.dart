import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../primitive/app_button.dart';

class AppTimePickerSheet extends StatefulWidget {
  const AppTimePickerSheet({
    required this.initialTime,
    required this.use24HourFormat,
    required this.applyLabel,
    super.key,
  });

  final TimeOfDay initialTime;
  final bool use24HourFormat;
  final String applyLabel;

  @override
  State<AppTimePickerSheet> createState() => _AppTimePickerSheetState();
}

class _AppTimePickerSheetState extends State<AppTimePickerSheet> {
  late int _hour;
  late int _minute;
  late bool _isAm;

  @override
  void initState() {
    super.initState();
    _hour = widget.initialTime.hour;
    _minute = widget.initialTime.minute;
    _isAm = widget.initialTime.period == DayPeriod.am;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: (MediaQuery.sizeOf(context).height * 0.28).clamp(
              180.0,
              240.0,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: colors.surfaceSunken,
              borderRadius: BorderRadius.circular(spacing.radiusXl),
              border: Border.all(color: colors.borderDefault),
            ),
            child: Row(
              children: [
                Expanded(
                  child: AppTimePickerWheel(
                    initialItem: widget.use24HourFormat
                        ? _hour
                        : ((_hour % 12 == 0 ? 12 : _hour % 12) - 1),
                    itemCount: widget.use24HourFormat ? 24 : 12,
                    labelBuilder: (index) => widget.use24HourFormat
                        ? index.toString().padLeft(2, '0')
                        : (index + 1).toString().padLeft(2, '0'),
                    onSelectedItemChanged: (index) {
                      setState(() {
                        final hourValue = widget.use24HourFormat
                            ? index
                            : index + 1;
                        if (widget.use24HourFormat) {
                          _hour = hourValue;
                        } else {
                          final baseHour = hourValue % 12;
                          _hour = _isAm ? baseHour : baseHour + 12;
                        }
                      });
                    },
                  ),
                ),
                Text(
                  ':',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Expanded(
                  child: AppTimePickerWheel(
                    initialItem: _minute,
                    itemCount: 60,
                    labelBuilder: (index) => index.toString().padLeft(2, '0'),
                    onSelectedItemChanged: (index) {
                      setState(() {
                        _minute = index;
                      });
                    },
                  ),
                ),
                if (!widget.use24HourFormat)
                  Expanded(
                    child: AppTimePickerWheel(
                      initialItem: _isAm ? 0 : 1,
                      itemCount: 2,
                      labelBuilder: (index) => index == 0 ? 'AM' : 'PM',
                      onSelectedItemChanged: (index) {
                        setState(() {
                          _isAm = index == 0;
                          final currentHour = _hour % 12;
                          _hour = _isAm ? currentHour : currentHour + 12;
                        });
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
        SizedBox(height: spacing.s6),
        AppButton.primary(
          isFullWidth: true,
          onPressed: () => Navigator.of(
            context,
          ).pop(TimeOfDay(hour: _hour, minute: _minute)),
          child: Text(widget.applyLabel),
        ),
      ],
    );
  }
}

class AppTimePickerWheel extends StatelessWidget {
  const AppTimePickerWheel({
    required this.initialItem,
    required this.itemCount,
    required this.labelBuilder,
    required this.onSelectedItemChanged,
    super.key,
  });

  final int initialItem;
  final int itemCount;
  final String Function(int index) labelBuilder;
  final ValueChanged<int> onSelectedItemChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;

    return CupertinoPicker(
      scrollController: FixedExtentScrollController(initialItem: initialItem),
      itemExtent: 40,
      selectionOverlay: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: colors.accentPrimarySubtle,
          border: Border.all(color: colors.borderAccent.withValues(alpha: 0.4)),
        ),
      ),
      onSelectedItemChanged: onSelectedItemChanged,
      children: List<Widget>.generate(
        itemCount,
        (index) => Center(
          child: Text(
            labelBuilder(index),
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
