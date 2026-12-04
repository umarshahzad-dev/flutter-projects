import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';
import 'package:qr_toolkit/features/create/widgets/qr_preview.dart';
import 'package:qr_toolkit/features/create/widgets/controls_panel.dart';
import 'package:qr_toolkit/services/export_service.dart';
import 'package:qr_toolkit/services/config_service.dart';

class CreatePage extends StatefulWidget {
  const CreatePage({super.key});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  QrConfiguration _currentConfiguration = const QrConfiguration();

  @override
  void initState() {
    super.initState();
    _loadSavedConfiguration();
  }

  Future<void> _loadSavedConfiguration() async {
    final savedConfig = await ConfigService.loadConfiguration();
    if (savedConfig != null && mounted) {
      setState(() {
        _currentConfiguration = savedConfig;
      });
    }
  }

  void _updateConfiguration(QrConfiguration newConfiguration) {
    setState(() {
      _currentConfiguration = newConfiguration;
    });
    // Save to storage in the background
    ConfigService.saveConfiguration(newConfiguration);
  }

    @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isDesktop = constraints.maxWidth > 800;

        // 1. The left side (The QR Preview inside a Card)
        final Widget previewPanel = Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Center(
                    child: QrPreview(configuration: _currentConfiguration),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: 250,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ExportService.downloadQrCodeAsPng(_currentConfiguration);
                    },
                    icon: const Icon(Icons.download),
                    label: const Text('Export PNG'),
                  ),
                ),
              ],
            ),
          ),
        );

        // 2. The right side (The Controls inside a Card)
        // Notice we removed the hardcoded grey color!
        final Widget controlsPanel = Card(
          margin: const EdgeInsets.all(16),
          child: ControlsPanel(
            currentConfiguration: _currentConfiguration,
            onConfigurationChanged: _updateConfiguration,
          ),
        );

        if (isDesktop) {
          return Row(
            children: [
              Expanded(child: previewPanel),
              SizedBox(width: 450, child: controlsPanel),
            ],
          );
        } else {
          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 400, child: previewPanel),
                controlsPanel,
              ],
            ),
          );
        }
      },
    );
  }
}
