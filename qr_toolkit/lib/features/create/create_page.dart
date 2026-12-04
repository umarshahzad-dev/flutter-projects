import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';
import 'package:qr_toolkit/features/create/widgets/qr_preview.dart';
import 'package:qr_toolkit/features/create/widgets/controls_panel.dart';
import 'package:qr_toolkit/services/config_service.dart';
import 'package:qr_toolkit/services/export_service.dart';

class CreatePage extends StatefulWidget {
  const CreatePage({super.key});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  QrConfiguration _currentConfiguration = const QrConfiguration();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSavedConfiguration();
  }

  Future<void> _loadSavedConfiguration() async {
    final savedConfig = await ConfigService.loadConfiguration();
    if (mounted) {
      setState(() {
        if (savedConfig != null) _currentConfiguration = savedConfig;
        _isLoading = false;
      });
    }
  }

  void _updateConfiguration(QrConfiguration newConfiguration) {
    setState(() => _currentConfiguration = newConfiguration);
    ConfigService.saveConfiguration(newConfiguration);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Center(child: CircularProgressIndicator());

    // The Left Panel (Preview)
    final Widget previewCard = Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize:
              MainAxisSize.min, // Prevents it from stretching infinitely
          children: [
            Text('Live Preview', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24),
            // Constrain the QR code so it doesn't stretch out of control
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320, maxHeight: 320),
              child: QrPreview(configuration: _currentConfiguration),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () =>
                    ExportService.downloadQrCodeAsPng(_currentConfiguration),
                icon: const Icon(Icons.download),
                label: const Text('Export PNG'),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    // The Right Panel (Controls)
    final Widget controls = ControlsPanel(
      currentConfiguration: _currentConfiguration,
      onConfigurationChanged: _updateConfiguration,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isDesktop = constraints.maxWidth > 900;

        if (isDesktop) {
          // Desktop: Side-by-side
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Side (Preview)
                Expanded(
                  flex: 5,
                  child: SingleChildScrollView(child: previewCard),
                ),
                const SizedBox(width: 24),
                // Right Side (Controls)
                Expanded(
                  flex: 6,
                  child: SingleChildScrollView(child: controls),
                ),
              ],
            ),
          );
        } else {
          // Mobile: Stacked (Fixes the blank screen crash!)
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [previewCard, const SizedBox(height: 16), controls],
          );
        }
      },
    );
  }
}
