import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';
import 'package:qr_toolkit/features/create/widgets/qr_preview.dart';
import 'package:qr_toolkit/features/create/widgets/controls_panel.dart';
import 'package:qr_toolkit/services/export_service.dart';

class CreatePage extends StatefulWidget {
  const CreatePage({super.key});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  QrConfiguration _currentConfiguration = const QrConfiguration();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isDesktop = constraints.maxWidth > 800;

                // 1. The left side (The QR Preview)
        final Widget previewPanel = Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center vertically
            children: [
              Expanded(
                child: Center(
                  child: QrPreview(configuration: _currentConfiguration),
                ),
              ),
              const SizedBox(height: 16),

              // The Export Button
              SizedBox(
                width: 250,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ExportService.downloadQrCodeAsPng(_currentConfiguration);
                  },
                  icon: const Icon(Icons.download),
                  label: const Text('Export PNG'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );

        // REPLACE the placeholder with the real ControlsPanel
        final Widget controlsPanel = Container(
          color: Colors.grey.shade100,
          child: ControlsPanel(
            currentConfiguration: _currentConfiguration,
            onConfigurationChanged: (newConfiguration) {
              setState(() {
                _currentConfiguration = newConfiguration;
              });
            },
          ),
        );

        if (isDesktop) {
          return Row(
            children: [
              Expanded(child: previewPanel),
              SizedBox(
                width: 450,
                child: controlsPanel,
              ), // Widened to fit the UI
            ],
          );
        } else {
          return Column(
            children: [
              Expanded(flex: 4, child: previewPanel),
              Expanded(flex: 5, child: controlsPanel),
            ],
          );
        }
      },
    );
  }
}
