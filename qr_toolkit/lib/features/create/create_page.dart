import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';
import 'package:qr_toolkit/features/create/widgets/qr_preview.dart';
import 'package:qr_toolkit/features/create/widgets/controls_panel.dart'; // <-- Import this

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

        final Widget previewPanel = Padding(
          padding: const EdgeInsets.all(24.0),
          child: QrPreview(configuration: _currentConfiguration),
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
