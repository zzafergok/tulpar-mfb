import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../demos/app_avatar_demo.dart';
import '../demos/app_badge_demo.dart';
import '../demos/app_button_demo.dart';
import '../demos/app_button_group_demo.dart';
import '../demos/app_chip_demo.dart';
import '../demos/app_divider_demo.dart';
import '../demos/app_glass_and_effects_demo.dart';
import '../demos/app_text_field_demo.dart';
import 'component_entry.dart';

final ExplorerCategory primitiveCategory = ExplorerCategory(
  name: 'Primitive',
  icon: LucideIcons.blocks,
  components: [
    ComponentEntry(
      name: 'AppButton',
      description: 'Buton varyantlarını ve loading durumlarını gösterir.',
      icon: LucideIcons.mousePointerClick,
      demoBuilder: (_) => const AppButtonDemo(),
    ),
    ComponentEntry(
      name: 'AppButtonGroup',
      description: 'Tekli-çoklu seçim ve yapışık-ayrık düzeni gösterir.',
      icon: LucideIcons.layoutGrid,
      demoBuilder: (_) => const AppButtonGroupDemo(),
    ),
    ComponentEntry(
      name: 'AppTextField',
      description: 'Form girişleri ve hata durumlarını sergiler.',
      icon: LucideIcons.textCursorInput,
      demoBuilder: (_) => const AppTextFieldDemo(),
    ),
    ComponentEntry(
      name: 'AppChip',
      description: 'Filtre ve tag seçim yüzeylerini gösterir.',
      icon: LucideIcons.tag,
      demoBuilder: (_) => const AppChipDemo(),
    ),
    ComponentEntry(
      name: 'AppAvatar',
      description: 'Görsel, initials ve online dot kullanımını sunar.',
      icon: LucideIcons.circleUserRound,
      demoBuilder: (_) => const AppAvatarDemo(),
    ),
    ComponentEntry(
      name: 'AppBadge',
      description: 'Sayısal, label ve dot badge varyantlarını gösterir.',
      icon: LucideIcons.bellRing,
      demoBuilder: (_) => const AppBadgeDemo(),
    ),
    ComponentEntry(
      name: 'AppDivider',
      description: 'Inset ve tam genişlik divider kullanımlarını gösterir.',
      icon: LucideIcons.minus,
      demoBuilder: (_) => const AppDividerDemo(),
    ),
    ComponentEntry(
      name: 'Effects & Primitives',
      description:
          'AppGlassCard, AppPressable, Sparkline ve StatCard demoları.',
      icon: LucideIcons.sparkles,
      demoBuilder: (_) => const AppGlassAndEffectsDemo(),
    ),
  ],
);
