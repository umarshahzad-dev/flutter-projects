import 'package:material_ui/material_ui.dart';

// This acts as a global variable that the Scan, History, and Create pages can all listen to.
final ValueNotifier<String?> sendToCreateNotifier = ValueNotifier<String?>(
  null,
);
