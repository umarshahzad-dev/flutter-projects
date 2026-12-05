import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/features/create/create_page.dart';
import 'package:qr_toolkit/screens/history_tab.dart';
import 'package:qr_toolkit/screens/scan_tab.dart';
import 'package:qr_toolkit/theme/app_theme.dart';
import 'package:qr_toolkit/models/app_state.dart';

void main() {
  runApp(const MainApp());
}

/// The root application widget handling global theme and navigation state.
class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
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
    final ColorScheme colors = Theme.of(context).colorScheme;

    return MaterialApp(
      title: 'QR Toolkit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: _currentThemeMode,

      home: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Container(
                width: 36,
                height: 36,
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
            IconButton(
              icon: Icon(
                _currentThemeMode == ThemeMode.light
                    ? Icons.dark_mode
                    : Icons.light_mode,
              ),
              onPressed: _toggleTheme,
              style: IconButton.styleFrom(
                backgroundColor: colors.surface,
                shape: const CircleBorder(),
              ),
            ),
            const SizedBox(width: 16),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(64),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
              alignment: Alignment.center,
              child: ValueListenableBuilder<int>(
                valueListenable: currentTabIndex,
                builder: (context, selectedIndex, _) {
                  return Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildNavButton(
                          0,
                          'Create',
                          Icons.qr_code_2,
                          colors,
                          selectedIndex,
                        ),
                        _buildNavButton(
                          1,
                          'Scan',
                          Icons.camera_alt,
                          colors,
                          selectedIndex,
                        ),
                        _buildNavButton(
                          2,
                          'History',
                          Icons.history,
                          colors,
                          selectedIndex,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),

        // IndexedStack preserves the state of all three pages (e.g., keeps camera alive)
        body: ValueListenableBuilder<int>(
          valueListenable: currentTabIndex,
          builder: (context, selectedIndex, _) {
            return IndexedStack(
              index: selectedIndex,
              children: const [CreatePage(), ScanTab(), HistoryTab()],
            );
          },
        ),
      ),
    );
  }

  /// Builds the pill-shaped navigation buttons.
  Widget _buildNavButton(
    int index,
    String label,
    IconData icon,
    ColorScheme colors,
    int selectedIndex,
  ) {
    final bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => currentTabIndex.value = index,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? colors.onPrimary : colors.onSurfaceVariant,
            ),
            if (isSelected) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: colors.onPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
