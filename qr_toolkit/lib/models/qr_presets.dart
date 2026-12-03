import 'package:material_ui/material_ui.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';

class QrPreset {
  final String presetName;
  final QrConfiguration configuration;

  const QrPreset({required this.presetName, required this.configuration});
}

// A list of our pre-designed themes
final List<QrPreset> availablePresets = [
  // 1. Default (Black & White)
  const QrPreset(
    presetName: 'Default',
    configuration: QrConfiguration(
      pixelShape: PixelShape.circularDots,
      cornerStyle: CornerStyle.extraRounded,
    ),
  ),

  // 2. Vercel Dark (Black background, white dots)
  const QrPreset(
    presetName: 'Vercel Dark',
    configuration: QrConfiguration(
      canvasBackgroundColor: Color(0xFF000000),
      pixelColor: Color(0xFFFFFFFF),
      outerCornerColor: Color(0xFFFFFFFF),
      innerCornerColor: Color(0xFF000000),
      pixelShape: PixelShape.circularDots,
      cornerStyle: CornerStyle.sharpSquare,
    ),
  ),

  // 3. Supabase Green
  const QrPreset(
    presetName: 'Supabase',
    configuration: QrConfiguration(
      canvasBackgroundColor: Color(0xFF1C1C1C),
      pixelColor: Color(0xFF3ECF8E),
      outerCornerColor: Color(0xFF3ECF8E),
      innerCornerColor: Color(0xFF1C1C1C),
      pixelShape: PixelShape.smoothBlobs,
      cornerStyle: CornerStyle.extraRounded,
    ),
  ),

  // 4. VueJS (Green & Navy)
  const QrPreset(
    presetName: 'VueJS',
    configuration: QrConfiguration(
      canvasBackgroundColor: Color(0xFFFFFFFF),
      pixelColor: Color(0xFF42B883),
      outerCornerColor: Color(0xFF35495E),
      innerCornerColor: Color(0xFF42B883),
      pixelShape: PixelShape.sharpSquares,
      cornerStyle: CornerStyle.sharpSquare,
    ),
  ),
];
