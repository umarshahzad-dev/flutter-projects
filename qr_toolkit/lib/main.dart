import 'package:material_ui/material_ui.dart';

import 'screens/generate_tab.dart';
import 'screens/scan_tab.dart';
import 'screens/history_tab.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QR Toolkit',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('QR Toolkit'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Generate', icon: Icon(Icons.qr_code)),
                Tab(text: 'Scan', icon: Icon(Icons.camera_alt)),
                Tab(text: 'History', icon: Icon(Icons.history),),
              ],
            ),
          ),
          body: const TabBarView(children: [GenerateTab(), ScanTab(), HistoryTab()]),
        ),
      ),
    );
  }
}
