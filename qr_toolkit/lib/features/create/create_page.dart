import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';
import 'package:qr_toolkit/features/create/widgets/qr_preview.dart';
import 'package:qr_toolkit/features/create/widgets/controls_panel.dart';
import 'package:qr_toolkit/services/config_service.dart';
import 'package:qr_toolkit/services/export_service.dart';
import 'package:qr_toolkit/models/app_state.dart';

class CreatePage extends StatefulWidget {
  const CreatePage({super.key});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  QrConfiguration _currentConfiguration = const QrConfiguration();
  bool _isLoading = true; // Show a loading spinner while fetching from disk

  @override
  void initState() {
    super.initState();
    _loadSavedConfiguration();

    // Listen for data sent from the History tab
    sendToCreateNotifier.addListener(_handleIncomingData);
  }

  @override
  void dispose() {
    sendToCreateNotifier.removeListener(_handleIncomingData);
    super.dispose();
  }

  // Add this function
  void _handleIncomingData() {
    final newData = sendToCreateNotifier.value;
    if (newData != null) {
      setState(() {
        _currentConfiguration = _currentConfiguration.copyWith(
          contentType: QrContentType.text, // Force it to text mode
          qrContentText: newData, // Set the scanned text
        );
      });
      ConfigService.saveConfiguration(_currentConfiguration);
      sendToCreateNotifier.value = null; // Reset the notifier
    }
  }

  Future<void> _loadSavedConfiguration() async {
    final savedConfig = await ConfigService.loadConfiguration();
    if (mounted) {
      setState(() {
        if (savedConfig != null) {
          _currentConfiguration = savedConfig;
        }
        _isLoading = false;
      });
    }
  }

  void _updateConfiguration(QrConfiguration newConfiguration) {
    setState(() {
      _currentConfiguration = newConfiguration;
    });
    // This saves to the device silently in the background!
    ConfigService.saveConfiguration(newConfiguration);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isDesktop = constraints.maxWidth > 800;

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

        final Widget controlsPanel = Card(
          margin: const EdgeInsets.all(16),
          child: ControlsPanel(
            currentConfiguration: _currentConfiguration,
            // CRITICAL: Make sure it calls _updateConfiguration here!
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
