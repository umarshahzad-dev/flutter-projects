import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/features/create/create_page.dart';
import 'package:qr_toolkit/screens/history_tab.dart';
import 'package:qr_toolkit/screens/scan_tab.dart';
import 'package:qr_toolkit/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

// 1. Changed to StatefulWidget to manage the theme state
class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  // 2. State variable to track the current theme mode
  ThemeMode _currentThemeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _currentThemeMode = _currentThemeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QR Toolkit',
      debugShowCheckedModeBanner: false,

      // 3. Apply our custom themes
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: _currentThemeMode,

      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('QR Toolkit'),
            actions: [
              // 4. The Dark Mode Toggle Button
              IconButton(
                icon: Icon(
                  _currentThemeMode == ThemeMode.light
                      ? Icons.dark_mode
                      : Icons.light_mode,
                ),
                onPressed: _toggleTheme,
                tooltip: 'Toggle Theme',
              ),
            ],
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Create', icon: Icon(Icons.qr_code)),
                Tab(text: 'Scan', icon: Icon(Icons.camera_alt)),
                Tab(text: 'History', icon: Icon(Icons.history)),
              ],
            ),
          ),
          body: const TabBarView(
            children: [CreatePage(), ScanTab(), HistoryTab()],
          ),
        ),
      ),
    );
  }
}
