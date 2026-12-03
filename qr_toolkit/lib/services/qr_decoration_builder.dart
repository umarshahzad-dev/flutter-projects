import 'package:material_ui/material_ui.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';

class QrDecorationBuilder {
  static PrettyQrDecoration buildDecoration(QrConfiguration config) {
    return PrettyQrDecoration(
      background: config.canvasBackgroundColor,
      quietZone: PrettyQrQuietZone.modules(config.quietZonePadding),

            // The package marks this as experimental, but it is the correct way to style it.
      // ignore: experimental_member_use
      shape: PrettyQrShape.custom(
        _getPixelShape(config.pixelShape, config.pixelColor),
        finderPattern: _getCornerShape(
          config.cornerStyle,
          config.outerCornerColor,
        ),
        alignmentPatterns: _getCornerShape(
          config.cornerStyle,
          config.innerCornerColor,
        ),
      ),

      image: _getLogoImage(config),
    );
  }

  // Return type is PrettyQrShape, the common base class
  static PrettyQrShape _getPixelShape(PixelShape shape, Color color) {
    switch (shape) {
      case PixelShape.circularDots:
        return PrettyQrDotsSymbol(color: color);
      case PixelShape.smoothBlobs:
        return PrettyQrSmoothSymbol(color: color, roundFactor: 1);
      case PixelShape.sharpSquares:
        return PrettyQrSquaresSymbol(color: color, rounding: 0);
    }
  }

  // Return type is PrettyQrShape
  static PrettyQrShape _getCornerShape(CornerStyle style, Color color) {
    switch (style) {
      case CornerStyle.sharpSquare:
        return PrettyQrSquaresSymbol(color: color, rounding: 0);
      case CornerStyle.extraRounded:
        return PrettyQrSmoothSymbol(color: color, roundFactor: 1);
      case CornerStyle.roundDot:
        return PrettyQrDotsSymbol(color: color);
    }
  }

  static PrettyQrDecorationImage? _getLogoImage(QrConfiguration config) {
    if (config.centerLogoUrl == null || config.centerLogoUrl!.isEmpty) {
      return null;
    }
    return PrettyQrDecorationImage(
      image: NetworkImage(config.centerLogoUrl!),
      scale: config.logoSizeScale,
      position: PrettyQrDecorationImagePosition.embedded,
    );
  }
}
