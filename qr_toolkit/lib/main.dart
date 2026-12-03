import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/features/create/create_page.dart';
// Make sure you have these files from earlier!
import 'package:qr_toolkit/screens/scan_tab.dart';
import 'package:qr_toolkit/screens/history_tab.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QR Toolkit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: DefaultTabController(
        length: 3, // We now have 3 tabs
        child: Scaffold(
          appBar: AppBar(
            title: Text('QR Toolkit'),
            bottom: TabBar(
              tabs: [
                Tab(text: 'Create', icon: Icon(Icons.qr_code)),
                Tab(text: 'Scan', icon: Icon(Icons.camera_alt)),
                Tab(text: 'History', icon: Icon(Icons.history)),
              ],
            ),
          ),
          body: TabBarView(children: [CreatePage(), ScanTab(), HistoryTab()]),
        ),
      ),
    );
  }
}
