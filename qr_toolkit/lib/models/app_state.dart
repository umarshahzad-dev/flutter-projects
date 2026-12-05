import 'package:material_ui/material_ui.dart';

// Holds data to pass from History to Create
final ValueNotifier<String?> sendToCreateNotifier = ValueNotifier<String?>(
  null,
);

// Holds the currently selected tab index (0 = Create, 1 = Scan, 2 = History)
final ValueNotifier<int> currentTabIndex = ValueNotifier<int>(0);
