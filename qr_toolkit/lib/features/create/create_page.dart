import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';
import 'package:qr_toolkit/features/create/widgets/qr_preview.dart';

class CreatePage extends StatefulWidget {
  const CreatePage({super.key});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  // This is our single source of truth for the entire screen
  QrConfiguration _currentConfiguration = const QrConfiguration();

  @override
  Widget build(BuildContext context) {
    // We use LayoutBuilder to make the app responsive (Phone vs Desktop)
    return LayoutBuilder(
      builder: (context, constraints) {
        // If the screen is wider than 800 pixels, treat it as desktop
        final bool isDesktop = constraints.maxWidth > 800;

        // 1. The left side (The QR Preview)
        final Widget previewPanel = Padding(
          padding: const EdgeInsets.all(24.0),
          child: QrPreview(configuration: _currentConfiguration),
        );

        // 2. The right side (The Controls)
        final Widget controlsPanel = Container(
          color: Colors.grey.shade100,
          padding: const EdgeInsets.all(24.0),
          child: const Center(child: Text('Controls will go here!')),
        );

        // 3. Decide how to lay them out
        if (isDesktop) {
          // Side-by-side for desktop
          return Row(
            children: [
              Expanded(child: previewPanel),
              SizedBox(
                width: 400, // Fixed width for the control sidebar
                child: controlsPanel,
              ),
            ],
          );
        } else {
          // Stacked for mobile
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
