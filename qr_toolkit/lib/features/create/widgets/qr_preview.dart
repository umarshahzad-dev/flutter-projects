import 'package:material_ui/material_ui.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';
import 'package:qr_toolkit/services/qr_decoration_builder.dart';

class QrPreview extends StatelessWidget {
  final QrConfiguration configuration;

  const QrPreview({super.key, required this.configuration});

  @override
  Widget build(BuildContext context) {
    // 1. If the user deletes all text, show a blank space so the app doesn't crash
    final String safeQrContent = configuration.qrContentText.trim().isEmpty
        ? ' '
        : configuration.qrContentText.trim();

    // 2. Generate the raw data for the QR code
    // We use ErrorCorrectLevel.H (High) so there is plenty of room for a logo in the middle
    final QrCode rawQrCode = QrCode.fromData(
      data: safeQrContent,
      errorCorrectLevel: QrErrorCorrectLevel.H,
    );
    final QrImage qrImage = QrImage(rawQrCode);

    // 3. Translate our configuration into the package's decoration
    final PrettyQrDecoration qrDecoration = QrDecorationBuilder.buildDecoration(
      configuration,
    );

    // 4. Build the UI
    return Container(
      padding: const EdgeInsets.all(24), // Empty space around the QR code
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            // Changed withOpacity to withValues(alpha: ...)
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          // The ValueKey tells Flutter to animate ONLY when the decoration changes
          child: ClipRRect(
            key: ValueKey(qrDecoration),
            borderRadius: BorderRadius.circular(8),
            child: PrettyQrView(qrImage: qrImage, decoration: qrDecoration),
          ),
        ),
      ),
    );
  }
}
