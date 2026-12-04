import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/features/create/create_page.dart';
import 'package:qr_toolkit/screens/history_tab.dart';
import 'package:qr_toolkit/screens/scan_tab.dart';
import 'package:qr_toolkit/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  ThemeMode _currentThemeMode = ThemeMode.light;
  int _selectedIndex = 0; // 0 = Create, 1 = Scan, 2 = History

  void _toggleTheme() {
    setState(() {
      _currentThemeMode = _currentThemeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return MaterialApp(
      title: 'QR Toolkit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: _currentThemeMode,
      
      home: Scaffold(
        appBar: AppBar(
          // The Stitch Logo Area
          title: Row(
            children: [
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.qr_code_2, color: colors.onPrimary, size: 20),
              ),
              const SizedBox(width: 12),
              Text('QR Toolkit', style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
          actions: [
            // Dark Mode Toggle
            IconButton(
              icon: Icon(_currentThemeMode == ThemeMode.light ? Icons.dark_mode : Icons.light_mode),
              onPressed: _toggleTheme,
              style: IconButton.styleFrom(
                backgroundColor: colors.surface,
                shape: const CircleBorder(),
              ),
            ),
            const SizedBox(width: 16),
          ],
          // The Pill Navigation Tabs
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(64),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
              alignment: Alignment.center,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(100), // Full pill shape
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildNavButton(0, 'Create', Icons.qr_code_2, colors),
                    _buildNavButton(1, 'Scan', Icons.camera_alt, colors),
                    _buildNavButton(2, 'History', Icons.history, colors),
                  ],
                ),
              ),
            ),
          ),
        ),
        
        // The Screen Switcher
        body: IndexedStack(
          index: _selectedIndex,
          children: const [
            CreatePage(),
            ScanTab(),
            HistoryTab(),
          ],
        ),
      ),
    );
  }

  // A helper widget to build the pill-shaped buttons
  Widget _buildNavButton(int index, String label, IconData icon, ColorScheme colors) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: isSelected ? colors.onPrimary : colors.onSurfaceVariant),
            if (isSelected) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(color: colors.onPrimary, fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ],
          ],
        ),
      ),
    );
  }
}