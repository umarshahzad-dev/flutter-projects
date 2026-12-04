import 'package:material_ui/material_ui.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';
import 'package:qr_toolkit/models/qr_presets.dart';

class ControlsPanel extends StatelessWidget {
  final QrConfiguration currentConfiguration;
  final ValueChanged<QrConfiguration> onConfigurationChanged;

  const ControlsPanel({
    super.key,
    required this.currentConfiguration,
    required this.onConfigurationChanged,
  });

  Future<void> _openColorPicker(
    BuildContext context,
    Color initialColor,
    ValueChanged<Color> onColorSelected,
  ) async {
    final Color pickedColor = await showColorPickerDialog(
      context,
      initialColor,
      title: Text(
        'Select Color',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      width: 40,
      height: 40,
      borderRadius: 16,
    );
    onColorSelected(pickedColor);
  }

  @override
  Widget build(BuildContext context) {
    // Get theme colors for dynamic styling
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    final Color labelColor = Theme.of(context).colorScheme.onSurfaceVariant;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // ==========================================
        // 1. CONTENT SECTION
        // ==========================================
        Text(
          'CONTENT',
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: currentConfiguration.qrContentText,
          decoration: const InputDecoration(
            labelText: 'URL or Text',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.link),
          ),
          onChanged: (newText) {
            onConfigurationChanged(
              currentConfiguration.copyWith(qrContentText: newText),
            );
          },
        ),

        const SizedBox(height: 24),

        // ==========================================
        // 2. PRESETS SECTION
        // ==========================================
        Text(
          'PRESETS',
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: availablePresets.map((preset) {
            return ActionChip(
              label: Text(preset.presetName),
              onPressed: () {
                final newConfig = preset.configuration.copyWith(
                  qrContentText: currentConfiguration.qrContentText,
                  imageSizeInPixels: currentConfiguration.imageSizeInPixels,
                  centerLogoUrl: currentConfiguration.centerLogoUrl,
                );
                onConfigurationChanged(newConfig);
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 24),

        // ==========================================
        // 3. COLORS SECTION
        // ==========================================
        Text(
          'COLORS',
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
        ),
        const SizedBox(height: 8),

        _ColorSelectorTile(
          label: 'Background',
          currentColor: currentConfiguration.canvasBackgroundColor,
          onTap: () => _openColorPicker(
            context,
            currentConfiguration.canvasBackgroundColor,
            (color) => onConfigurationChanged(
              currentConfiguration.copyWith(canvasBackgroundColor: color),
            ),
          ),
        ),
        _ColorSelectorTile(
          label: 'Pixel Dots',
          currentColor: currentConfiguration.pixelColor,
          onTap: () => _openColorPicker(
            context,
            currentConfiguration.pixelColor,
            (color) => onConfigurationChanged(
              currentConfiguration.copyWith(pixelColor: color),
            ),
          ),
        ),
        _ColorSelectorTile(
          label: 'Outer Corners',
          currentColor: currentConfiguration.outerCornerColor,
          onTap: () => _openColorPicker(
            context,
            currentConfiguration.outerCornerColor,
            (color) => onConfigurationChanged(
              currentConfiguration.copyWith(outerCornerColor: color),
            ),
          ),
        ),
        _ColorSelectorTile(
          label: 'Inner Corners',
          currentColor: currentConfiguration.innerCornerColor,
          onTap: () => _openColorPicker(
            context,
            currentConfiguration.innerCornerColor,
            (color) => onConfigurationChanged(
              currentConfiguration.copyWith(innerCornerColor: color),
            ),
          ),
        ),

        const SizedBox(height: 24),

        // ==========================================
        // 4. SHAPES SECTION
        // ==========================================
        Text(
          'SHAPES',
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
        ),
        const SizedBox(height: 8),

        Text('Pixel Style', style: TextStyle(fontSize: 12, color: labelColor)),
        const SizedBox(height: 4),
        SegmentedButton<PixelShape>(
          segments: const [
            ButtonSegment(value: PixelShape.circularDots, label: Text('Dots')),
            ButtonSegment(
              value: PixelShape.sharpSquares,
              label: Text('Square'),
            ),
            ButtonSegment(value: PixelShape.smoothBlobs, label: Text('Smooth')),
          ],
          selected: {currentConfiguration.pixelShape},
          onSelectionChanged: (newSelection) {
            onConfigurationChanged(
              currentConfiguration.copyWith(pixelShape: newSelection.first),
            );
          },
        ),

        const SizedBox(height: 12),

        Text('Corner Style', style: TextStyle(fontSize: 12, color: labelColor)),
        const SizedBox(height: 4),
        SegmentedButton<CornerStyle>(
          segments: const [
            ButtonSegment(value: CornerStyle.roundDot, label: Text('Dot')),
            ButtonSegment(
              value: CornerStyle.sharpSquare,
              label: Text('Square'),
            ),
            ButtonSegment(
              value: CornerStyle.extraRounded,
              label: Text('Rounded'),
            ),
          ],
          selected: {currentConfiguration.cornerStyle},
          onSelectionChanged: (newSelection) {
            onConfigurationChanged(
              currentConfiguration.copyWith(cornerStyle: newSelection.first),
            );
          },
        ),

        const SizedBox(height: 24),

        // ==========================================
        // 5. CENTER LOGO SECTION
        // ==========================================
        Text(
          'CENTER LOGO',
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: currentConfiguration.centerLogoUrl,
          decoration: const InputDecoration(
            labelText: 'Image URL (optional)',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.image),
          ),
          onChanged: (newUrl) {
            onConfigurationChanged(
              currentConfiguration.copyWith(
                centerLogoUrl: newUrl.isEmpty ? null : newUrl,
              ),
            );
          },
        ),

        const SizedBox(height: 24),

        // ==========================================
        // 6. LAYOUT SECTION
        // ==========================================
        Text(
          'LAYOUT',
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
        ),
        const SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Image Size'),
            Text('${currentConfiguration.imageSizeInPixels.toInt()} px'),
          ],
        ),
        Slider(
          value: currentConfiguration.imageSizeInPixels.toDouble(),
          min: 200,
          max: 800,
          divisions: 12,
          onChanged: (newValue) {
            onConfigurationChanged(
              currentConfiguration.copyWith(
                imageSizeInPixels: newValue.toInt(),
              ),
            );
          },
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Quiet Zone (Padding)'),
            Text('${currentConfiguration.quietZonePadding.toInt()} modules'),
          ],
        ),
        Slider(
          value: currentConfiguration.quietZonePadding,
          min: 0,
          max: 10,
          divisions: 10,
          onChanged: (newValue) {
            onConfigurationChanged(
              currentConfiguration.copyWith(quietZonePadding: newValue),
            );
          },
        ),

        // Adding a little padding at the bottom so the list doesn't touch the edge
        const SizedBox(height: 40),
      ],
    );
  }
}

// A small reusable widget to display a color and its label
class _ColorSelectorTile extends StatelessWidget {
  final String label;
  final Color currentColor;
  final VoidCallback onTap;

  const _ColorSelectorTile({
    required this.label,
    required this.currentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: currentColor,
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(width: 12),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
              const Spacer(),
              Icon(
                Icons.colorize,
                size: 20,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
