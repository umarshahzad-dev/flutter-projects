import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text('QR Toolkit'),
            bottom: TabBar(
              tabs: [
                Tab(text: 'Generate'),
                Tab(text: 'Scan'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              GenerateTab(),
              Center(child: Text('Scan QR Code')),
            ],
          ),
        ),
      ),
    );
  }
}

class GenerateTab extends StatefulWidget {
  const GenerateTab({super.key});

  @override
  State<GenerateTab> createState() => _GenerateTabState();
}

class _GenerateTabState extends State<GenerateTab> {
  final TextEditingController _controller = TextEditingController();

  String _qrData = 'https://flutter.dev';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Enter URL or Text',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: () {
              setState(() {
                _qrData = _controller.text;
              });
            },
            child: const Text('Generate QR Code'),
          ),

          const SizedBox(height: 32),

          if (_qrData.isNotEmpty)
            QrImageView(
              data: _qrData,
              version: QrVersions.auto,
              size: 250.0,
              backgroundColor: Colors.white,
            ),
        ],
      ),
    );
  }
}
