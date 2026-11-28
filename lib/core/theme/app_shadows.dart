import 'package:flutter/material.dart';

class AppShadows {
  static const soft = [
    BoxShadow(color: Color(0x1F000000), blurRadius: 8, offset: Offset(0, 2)),
  ];

  static const card = [
    BoxShadow(color: Color(0x3D000000), blurRadius: 12, offset: Offset(0, 4)),
  ];

  static const floating = [
    BoxShadow(color: Color(0x52000000), blurRadius: 24, offset: Offset(0, 8)),
  ];
}
