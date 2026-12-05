import 'package:material_ui/material_ui.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';
import 'package:qr_toolkit/models/qr_presets.dart';

class ControlsPanel extends StatefulWidget {
  final QrConfiguration currentConfiguration;
  final ValueChanged<QrConfiguration> onConfigurationChanged;

  const ControlsPanel({
    super.key,
    required this.currentConfiguration,
    required this.onConfigurationChanged,
  });

  @override
  State<ControlsPanel> createState() => _ControlsPanelState();
}

class _ControlsPanelState extends State<ControlsPanel> {
  // Text Controllers for our inputs
  late TextEditingController _textController;
  late TextEditingController _wifiNameController;
  late TextEditingController _wifiPasswordController;
  late TextEditingController _contactNameController;
  late TextEditingController _contactPhoneController;
  late TextEditingController _contactEmailController;
  late TextEditingController _logoUrlController;

    @override
  void initState() {
    super.initState();
    _textController = TextEditingController(
      text: widget.currentConfiguration.qrContentText,
    );
    _wifiNameController = TextEditingController(
      text: widget.currentConfiguration.wifiNetworkName,
    );
    _wifiPasswordController = TextEditingController(
      text: widget.currentConfiguration.wifiPassword,
    );
    _contactNameController = TextEditingController(
      text: widget.currentConfiguration.contactFullName,
    );
    _contactPhoneController = TextEditingController(
      text: widget.currentConfiguration.contactPhoneNumber,
    );
    _contactEmailController = TextEditingController(
      text: widget.currentConfiguration.contactEmailAddress,
    );
    _logoUrlController = TextEditingController(
      text: widget.currentConfiguration.centerLogoUrl,
    );
  }

  // NEW: This updates the text boxes when the saved data loads from the disk
  @override
  void didUpdateWidget(covariant ControlsPanel oldWidget) {
    super.didUpdateWidget(oldWidget);

    // If the configuration changed (e.g., loaded from storage), update the controllers
    if (widget.currentConfiguration != oldWidget.currentConfiguration) {
      _textController.text = widget.currentConfiguration.qrContentText;
      _wifiNameController.text = widget.currentConfiguration.wifiNetworkName;
      _wifiPasswordController.text = widget.currentConfiguration.wifiPassword;
      _contactNameController.text = widget.currentConfiguration.contactFullName;
      _contactPhoneController.text =
          widget.currentConfiguration.contactPhoneNumber;
      _contactEmailController.text =
          widget.currentConfiguration.contactEmailAddress;
      _logoUrlController.text = widget.currentConfiguration.centerLogoUrl ?? '';
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _wifiNameController.dispose();
    _wifiPasswordController.dispose();
    _contactNameController.dispose();
    _contactPhoneController.dispose();
    _contactEmailController.dispose();
    _logoUrlController.dispose();
    super.dispose();
  }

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
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    final QrConfiguration config = widget.currentConfiguration;

    // We use a Column here, not a ListView. The parent (CreatePage) handles the scrolling.
    return Column(
      children: [
        // ==========================================
        // CARD 1: CONTENT
        // ==========================================
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Content Type',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                SegmentedButton<QrContentType>(
                  segments: const [
                    ButtonSegment(
                      value: QrContentType.text,
                      label: Text('Text/URL'),
                    ),
                    ButtonSegment(
                      value: QrContentType.wifi,
                      label: Text('Wi-Fi'),
                    ),
                    ButtonSegment(
                      value: QrContentType.contact,
                      label: Text('Contact'),
                    ),
                  ],
                  selected: {config.contentType},
                  onSelectionChanged: (newSelection) {
                    widget.onConfigurationChanged(
                      config.copyWith(contentType: newSelection.first),
                    );
                  },
                ),
                const SizedBox(height: 16),
                // Show Text Fields based on type...
                if (config.contentType == QrContentType.text)
                  TextFormField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      labelText: 'Destination URL or Text',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) => widget.onConfigurationChanged(
                      config.copyWith(qrContentText: val),
                    ),
                  )
                else if (config.contentType == QrContentType.wifi) ...[
                  TextFormField(
                    controller: _wifiNameController,
                    decoration: const InputDecoration(
                      labelText: 'Network Name (SSID)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) => widget.onConfigurationChanged(
                      config.copyWith(wifiNetworkName: val),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _wifiPasswordController,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) => widget.onConfigurationChanged(
                      config.copyWith(wifiPassword: val),
                    ),
                  ),
                ] else if (config.contentType == QrContentType.contact) ...[
                  TextFormField(
                    controller: _contactNameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) => widget.onConfigurationChanged(
                      config.copyWith(contactFullName: val),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _contactEmailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) => widget.onConfigurationChanged(
                      config.copyWith(contactEmailAddress: val),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // ==========================================
        // CARD 2: PRESETS
        // ==========================================
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Presets', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: availablePresets.map((preset) {
                    return ActionChip(
                      label: Text(preset.presetName),
                      onPressed: () {
                        widget.onConfigurationChanged(
                          preset.configuration.copyWith(
                            contentType: config.contentType,
                            qrContentText: config.qrContentText,
                            centerLogoUrl: config.centerLogoUrl,
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // ==========================================
        // CARD 3: COLORS
        // ==========================================
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Colors', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 16),
                _ColorSelectorTile(
                  label: 'Background',
                  currentColor: config.canvasBackgroundColor,
                  onTap: () => _openColorPicker(
                    context,
                    config.canvasBackgroundColor,
                    (c) => widget.onConfigurationChanged(
                      config.copyWith(canvasBackgroundColor: c),
                    ),
                  ),
                ),
                _ColorSelectorTile(
                  label: 'Pixel Dots',
                  currentColor: config.pixelColor,
                  onTap: () => _openColorPicker(
                    context,
                    config.pixelColor,
                    (c) => widget.onConfigurationChanged(
                      config.copyWith(pixelColor: c),
                    ),
                  ),
                ),
                _ColorSelectorTile(
                  label: 'Outer Corners',
                  currentColor: config.outerCornerColor,
                  onTap: () => _openColorPicker(
                    context,
                    config.outerCornerColor,
                    (c) => widget.onConfigurationChanged(
                      config.copyWith(outerCornerColor: c),
                    ),
                  ),
                ),
                _ColorSelectorTile(
                  label: 'Inner Corners',
                  currentColor: config.innerCornerColor,
                  onTap: () => _openColorPicker(
                    context,
                    config.innerCornerColor,
                    (c) => widget.onConfigurationChanged(
                      config.copyWith(innerCornerColor: c),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

                // ==========================================
        // CARD 4: SHAPES & LAYOUT
        // ==========================================
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Shape Style',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                Text(
                  'Pixel Shape',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                SegmentedButton<PixelShape>(
                  segments: const [
                    ButtonSegment(
                      value: PixelShape.circularDots,
                      label: Text('Dots'),
                    ),
                    ButtonSegment(
                      value: PixelShape.sharpSquares,
                      label: Text('Square'),
                    ),
                    ButtonSegment(
                      value: PixelShape.smoothBlobs,
                      label: Text('Smooth'),
                    ),
                  ],
                  selected: {config.pixelShape},
                  onSelectionChanged: (s) => widget.onConfigurationChanged(
                    config.copyWith(pixelShape: s.first),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Corner Style',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                SegmentedButton<CornerStyle>(
                  segments: const [
                    ButtonSegment(
                      value: CornerStyle.roundDot,
                      label: Text('Dot'),
                    ),
                    ButtonSegment(
                      value: CornerStyle.sharpSquare,
                      label: Text('Square'),
                    ),
                    ButtonSegment(
                      value: CornerStyle.extraRounded,
                      label: Text('Rounded'),
                    ),
                  ],
                  selected: {config.cornerStyle},
                  onSelectionChanged: (s) => widget.onConfigurationChanged(
                    config.copyWith(cornerStyle: s.first),
                  ),
                ),

                const SizedBox(height: 24),
                Divider(color: Theme.of(context).colorScheme.outlineVariant),
                const SizedBox(height: 24),

                // MISSING: Center Logo URL
                Text(
                  'Center Logo',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _logoUrlController,
                  decoration: const InputDecoration(
                    labelText: 'Image URL (optional)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.image),
                  ),
                  onChanged: (val) => widget.onConfigurationChanged(
                    config.copyWith(centerLogoUrl: val.isEmpty ? null : val),
                  ),
                ),

                const SizedBox(height: 24),

                // MISSING: Layout Sliders
                Text(
                  'Image Size (${config.imageSizeInPixels.toInt()} px)',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Slider(
                  value: config.imageSizeInPixels.toDouble(),
                  min: 200,
                  max: 1024,
                  divisions: 16,
                  onChanged: (v) => widget.onConfigurationChanged(
                    config.copyWith(imageSizeInPixels: v.toInt()),
                  ),
                ),

                Text(
                  'Quiet Zone (Padding: ${config.quietZonePadding.toInt()})',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Slider(
                  value: config.quietZonePadding,
                  min: 0,
                  max: 10,
                  divisions: 10,
                  onChanged: (v) => widget.onConfigurationChanged(
                    config.copyWith(quietZonePadding: v),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}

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
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: currentColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade400),
                ),
              ),
              const SizedBox(width: 12),
              Text(label, style: Theme.of(context).textTheme.bodyMedium),
              const Spacer(),
              Icon(
                Icons.colorize,
                size: 18,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
