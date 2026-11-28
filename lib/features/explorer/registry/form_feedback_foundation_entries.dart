import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../demos/app_action_sheet_demo.dart';
import '../demos/app_alert_demo.dart';
import '../demos/app_checkbox_demo.dart';
import '../demos/app_checkbox_group_demo.dart';
import '../demos/app_date_picker_demo.dart';
import '../demos/app_date_range_picker_demo.dart';
import '../demos/app_dialog_demo.dart';
import '../demos/app_error_state_demo.dart';
import '../demos/app_form_demo.dart';
import '../demos/app_loading_indicator_demo.dart';
import '../demos/app_modal_demo.dart';
import '../demos/app_radio_demo.dart';
import '../demos/app_radio_group_demo.dart';
import '../demos/app_select_demo.dart';
import '../demos/app_slider_demo.dart';
import '../demos/app_switch_demo.dart';
import '../demos/app_theme_wrapper_demo.dart';
import '../demos/app_time_picker_demo.dart';
import '../demos/foundation_app_flow_demo.dart';
import '../demos/foundation_error_demo.dart';
import '../demos/foundation_pager_demo.dart';
import 'component_entry.dart';

final ExplorerCategory feedbackCategory = ExplorerCategory(
  name: 'Feedback',
  icon: LucideIcons.megaphone,
  components: [
    ComponentEntry(
      name: 'AppLoadingIndicator',
      description:
          'Loading indicator boyutlarını ve fullscreen overlayi gösterir.',
      icon: LucideIcons.hourglass,
      demoBuilder: (_) => const AppLoadingIndicatorDemo(),
    ),
    ComponentEntry(
      name: 'AppErrorState',
      description: 'Retry aksiyonlu hata yüzeyini test eder.',
      icon: LucideIcons.circleAlert,
      demoBuilder: (_) => const AppErrorStateDemo(),
    ),
    ComponentEntry(
      name: 'AppDialog',
      description: 'Confirm, alert ve destructive dialog akışlarını gösterir.',
      icon: LucideIcons.messageCircle,
      demoBuilder: (_) => const AppDialogDemo(),
    ),
    ComponentEntry(
      name: 'AppAlert',
      description: 'Inline alert banner varyantlarını karşılaştırır.',
      icon: LucideIcons.badgeAlert,
      demoBuilder: (_) => const AppAlertDemo(),
    ),
    ComponentEntry(
      name: 'AppModal',
      description: 'Merkezde açılan karar modallarını test eder.',
      icon: LucideIcons.square,
      demoBuilder: (_) => const AppModalDemo(),
    ),
    ComponentEntry(
      name: 'AppActionSheet',
      description:
          'Bağlamsal aksiyon listesi bottom sheet kullanımını gösterir.',
      icon: LucideIcons.ellipsis,
      demoBuilder: (_) => const AppActionSheetDemo(),
    ),
    ComponentEntry(
      name: 'AppThemeWrapper',
      description: 'Canlı tema geçişini ve token tutarlılığını doğrular.',
      icon: LucideIcons.palette,
      demoBuilder: (_) => const AppThemeWrapperDemo(),
    ),
  ],
);

final ExplorerCategory formCategory = ExplorerCategory(
  name: 'Form',
  icon: LucideIcons.squareCheck,
  components: [
    ComponentEntry(
      name: 'Form Validation',
      description:
          'Tüm form bileşenlerini, kurallarını ve submit akışını gösterir.',
      icon: LucideIcons.fileCheck2,
      demoBuilder: (_) => const AppFormDemo(),
    ),
    ComponentEntry(
      name: 'AppDatePicker',
      description: 'Bottom sheet takvim ile tek tarih seçimini gösterir.',
      icon: LucideIcons.calendarDays,
      demoBuilder: (_) => const AppDatePickerDemo(),
    ),
    ComponentEntry(
      name: 'AppTimePicker',
      description: 'Wheel picker ile saat seçim akışını sunar.',
      icon: LucideIcons.clock3,
      demoBuilder: (_) => const AppTimePickerDemo(),
    ),
    ComponentEntry(
      name: 'AppDateRangePicker',
      description: 'Tarih aralığı ve köprü highlight kullanımını gösterir.',
      icon: LucideIcons.calendarRange,
      demoBuilder: (_) => const AppDateRangePickerDemo(),
    ),
    ComponentEntry(
      name: 'AppSelect',
      description: 'Bottom sheet tabanlı tekli seçim alanını gösterir.',
      icon: LucideIcons.chevronDown,
      demoBuilder: (_) => const AppSelectDemo(),
    ),
    ComponentEntry(
      name: 'AppSwitch',
      description: 'Temalı toggle switch kullanımını listelerde gösterir.',
      icon: LucideIcons.toggleRight,
      demoBuilder: (_) => const AppSwitchDemo(),
    ),
    ComponentEntry(
      name: 'AppRadio',
      description: 'Tekil radio atomunu izole biçimde gösterir.',
      icon: LucideIcons.circleDot,
      demoBuilder: (_) => const AppRadioDemo(),
    ),
    ComponentEntry(
      name: 'AppRadioGroup',
      description: 'Radio grup yön ve seçim davranışını gösterir.',
      icon: LucideIcons.listTodo,
      demoBuilder: (_) => const AppRadioGroupDemo(),
    ),
    ComponentEntry(
      name: 'AppCheckbox',
      description: 'Tekil checkbox ve tristate durumunu gösterir.',
      icon: LucideIcons.square,
      demoBuilder: (_) => const AppCheckboxDemo(),
    ),
    ComponentEntry(
      name: 'AppCheckboxGroup',
      description: 'Select all destekli çoklu seçim grubunu gösterir.',
      icon: LucideIcons.listChecks,
      demoBuilder: (_) => const AppCheckboxGroupDemo(),
    ),
    ComponentEntry(
      name: 'AppSlider',
      description: 'Tekli ve range slider kullanımını gösterir.',
      icon: LucideIcons.slidersHorizontal,
      demoBuilder: (_) => const AppSliderDemo(),
    ),
  ],
);

final ExplorerCategory foundationCategory = ExplorerCategory(
  name: 'Foundation',
  icon: LucideIcons.layers,
  components: [
    ComponentEntry(
      name: 'App Flow',
      description:
          'Startup state, onboarding completion ve redirect mekanizmasını sunar.',
      icon: LucideIcons.layers,
      demoBuilder: (_) => const FoundationAppFlowDemo(),
    ),
    ComponentEntry(
      name: 'Pagination',
      description: 'PaginatedController ile sonsuz kaydırma akışını gösterir.',
      icon: LucideIcons.list,
      demoBuilder: (_) => const FoundationPagerDemo(),
    ),
    ComponentEntry(
      name: 'Global Error',
      description:
          'Sistem genelindeki hataların merkezi yakalanışını sergiler.',
      icon: LucideIcons.bug,
      demoBuilder: (_) => const FoundationErrorDemo(),
    ),
  ],
);
