import 'package:flutter/material.dart';

/// Her buton grubundaki bir elemanı temsil eder.
///
/// [value] seçim durumunu takip etmek için kullanılan benzersiz tanımlayıcıdır.
/// [label] metin içeriğini, [icon] ise opsiyonel görsel desteği belirler.
/// En az birinin verilmesi zorunludur.
class AppButtonGroupItem<T> {
  const AppButtonGroupItem({
    required this.value,
    this.label,
    this.icon,
    this.enabled = true,
  }) : assert(
         label != null || icon != null,
         'AppButtonGroupItem requires at least a label or an icon.',
       );

  final T value;
  final String? label;
  final IconData? icon;
  final bool enabled;
}
