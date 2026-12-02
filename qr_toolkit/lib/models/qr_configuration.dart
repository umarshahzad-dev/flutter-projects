import 'package:material_ui/material_ui.dart';

// 1. Enums for the shapes.
// We use descriptive names so we know exactly what they look like.
enum PixelShape { circularDots, smoothBlobs, sharpSquares }

enum CornerStyle { sharpSquare, extraRounded, roundDot }

class QrConfiguration {
  // 2. Explicit variable names
  final String qrContentText; // The URL or text to encode
  final int imageSizeInPixels; // How big the final image is

  final Color canvasBackgroundColor; // The background of the QR code
  final Color pixelColor; // The color of the tiny dots/squares
  final Color outerCornerColor; // The color of the 3 big square corners
  final Color innerCornerColor; // The color of the dots inside the corners

  final PixelShape pixelShape; // The shape of the tiny dots
  final CornerStyle cornerStyle; // The shape of the 3 big corners
  final double quietZonePadding; // The empty space around the QR code

  final String? centerLogoUrl; // Optional: URL for a logo in the middle
  final double logoSizeScale; // How big the logo is compared to the QR

  // 3. The Constructor with standard default values
  const QrConfiguration({
    this.qrContentText = 'https://flutter.dev',
    this.imageSizeInPixels = 320,
    this.canvasBackgroundColor = Colors.white,
    this.pixelColor = Colors.black,
    this.outerCornerColor = Colors.black,
    this.innerCornerColor = Colors.black,
    this.pixelShape = PixelShape.circularDots,
    this.cornerStyle = CornerStyle.extraRounded,
    this.quietZonePadding = 4.0,
    this.centerLogoUrl,
    this.logoSizeScale = 0.2,
  });

  // 4. The copyWith method (The magic update tool)
  QrConfiguration copyWith({
    String? qrContentText,
    int? imageSizeInPixels,
    Color? canvasBackgroundColor,
    Color? pixelColor,
    Color? outerCornerColor,
    Color? innerCornerColor,
    PixelShape? pixelShape,
    CornerStyle? cornerStyle,
    double? quietZonePadding,
    String? centerLogoUrl,
    double? logoSizeScale,
  }) {
    return QrConfiguration(
      qrContentText: qrContentText ?? this.qrContentText,
      imageSizeInPixels: imageSizeInPixels ?? this.imageSizeInPixels,
      canvasBackgroundColor:
          canvasBackgroundColor ?? this.canvasBackgroundColor,
      pixelColor: pixelColor ?? this.pixelColor,
      outerCornerColor: outerCornerColor ?? this.outerCornerColor,
      innerCornerColor: innerCornerColor ?? this.innerCornerColor,
      pixelShape: pixelShape ?? this.pixelShape,
      cornerStyle: cornerStyle ?? this.cornerStyle,
      quietZonePadding: quietZonePadding ?? this.quietZonePadding,
      centerLogoUrl: centerLogoUrl ?? this.centerLogoUrl,
      logoSizeScale: logoSizeScale ?? this.logoSizeScale,
    );
  }
}
