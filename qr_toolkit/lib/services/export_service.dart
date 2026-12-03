import 'dart:ui' as ui;
import 'dart:typed_data';

import 'package:file_saver/file_saver.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';
import 'package:qr_toolkit/services/qr_decoration_builder.dart';

class ExportService {
  static Future<void> downloadQrCodeAsPng(QrConfiguration configuration) async {
    final String safeText = configuration.qrContentText.trim().isEmpty
        ? ' '
        : configuration.qrContentText.trim();

    final QrCode rawQrCode = QrCode.fromData(
      data: safeText,
      errorCorrectLevel: QrErrorCorrectLevel.H,
    );
    final QrImage qrImage = QrImage(rawQrCode);
    final PrettyQrDecoration decoration = QrDecorationBuilder.buildDecoration(
      configuration,
    );

    // 1. Removed .toDouble() here, it needs an int
    // 2. Removed the '?' from ui.Image (it's non-nullable)
    final ui.Image generatedImage = await qrImage.toImage(
      size: configuration.imageSizeInPixels,
      decoration: decoration,
    );

    final ByteData? byteData = await generatedImage.toByteData(
      format: ui.ImageByteFormat.png,
    );
    if (byteData == null) return;

    final Uint8List pngBytes = byteData.buffer.asUint8List();

    // 3. Changed 'ext' to 'fileExtension' for the new file_saver API
    await FileSaver.instance.saveFile(
      name: 'my_custom_qr_code',
      bytes: pngBytes,
      fileExtension: 'png',
      mimeType: MimeType.png,
    );
  }
}
