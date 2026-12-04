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
    final Color labelColor = Theme.of(context).colorScheme.onSurfaceVariant;
    final QrConfiguration config = widget.currentConfiguration;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // ==========================================
        // 1. CONTENT TYPE SELECTOR
        // ==========================================
        Text(
          'CONTENT TYPE',
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
        ),
        const SizedBox(height: 8),
        SegmentedButton<QrContentType>(
          segments: const [
            ButtonSegment(
              value: QrContentType.text,
              label: Text('Text/URL'),
              icon: Icon(Icons.link),
            ),
            ButtonSegment(
              value: QrContentType.wifi,
              label: Text('Wi-Fi'),
              icon: Icon(Icons.wifi),
            ),
            ButtonSegment(
              value: QrContentType.contact,
              label: Text('Contact'),
              icon: Icon(Icons.person),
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

        // ==========================================
        // 2. DYNAMIC INPUT FIELDS (Based on Type)
        // ==========================================
        if (config.contentType == QrContentType.text) ...[
          TextFormField(
            controller: _textController,
            decoration: const InputDecoration(
              labelText: 'URL or Text',
              border: OutlineInputBorder(),
            ),
            onChanged: (val) => widget.onConfigurationChanged(
              config.copyWith(qrContentText: val),
            ),
          ),
        ] else if (config.contentType == QrContentType.wifi) ...[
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
          const SizedBox(height: 8),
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
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: config.wifiSecurityType,
            decoration: const InputDecoration(
              labelText: 'Security Type',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: 'WPA', child: Text('WPA/WPA2')),
              DropdownMenuItem(value: 'WEP', child: Text('WEP')),
              DropdownMenuItem(value: 'nopass', child: Text('None (Open)')),
            ],
            onChanged: (val) {
              if (val != null){
                widget.onConfigurationChanged(
                  config.copyWith(wifiSecurityType: val),
                );
              }
                
            },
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
          const SizedBox(height: 8),
          TextFormField(
            controller: _contactPhoneController,
            decoration: const InputDecoration(
              labelText: 'Phone Number',
              border: OutlineInputBorder(),
            ),
            onChanged: (val) => widget.onConfigurationChanged(
              config.copyWith(contactPhoneNumber: val),
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _contactEmailController,
            decoration: const InputDecoration(
              labelText: 'Email Address',
              border: OutlineInputBorder(),
            ),
            onChanged: (val) => widget.onConfigurationChanged(
              config.copyWith(contactEmailAddress: val),
            ),
          ),
        ],

        const SizedBox(height: 24),

        // ==========================================
        // 3. PRESETS SECTION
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
                // Keep the current content type and data, just change styles
                final newConfig = preset.configuration.copyWith(
                  contentType: config.contentType,
                  qrContentText: config.qrContentText,
                  wifiNetworkName: config.wifiNetworkName,
                  wifiPassword: config.wifiPassword,
                  wifiSecurityType: config.wifiSecurityType,
                  contactFullName: config.contactFullName,
                  contactPhoneNumber: config.contactPhoneNumber,
                  contactEmailAddress: config.contactEmailAddress,
                  imageSizeInPixels: config.imageSizeInPixels,
                  centerLogoUrl: config.centerLogoUrl,
                );
                widget.onConfigurationChanged(newConfig);
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 24),

        // ==========================================
        // 4. STYLING (Colors, Shapes, Logo, Layout)
        // ==========================================
        Text(
          'STYLING',
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
        ),
        const SizedBox(height: 8),

        _ColorSelectorTile(
          label: 'Background',
          currentColor: config.canvasBackgroundColor,
          onTap: () => _openColorPicker(
            context,
            config.canvasBackgroundColor,
            (color) => widget.onConfigurationChanged(
              config.copyWith(canvasBackgroundColor: color),
            ),
          ),
        ),
        _ColorSelectorTile(
          label: 'Pixel Dots',
          currentColor: config.pixelColor,
          onTap: () => _openColorPicker(
            context,
            config.pixelColor,
            (color) => widget.onConfigurationChanged(
              config.copyWith(pixelColor: color),
            ),
          ),
        ),
        _ColorSelectorTile(
          label: 'Outer Corners',
          currentColor: config.outerCornerColor,
          onTap: () => _openColorPicker(
            context,
            config.outerCornerColor,
            (color) => widget.onConfigurationChanged(
              config.copyWith(outerCornerColor: color),
            ),
          ),
        ),
        _ColorSelectorTile(
          label: 'Inner Corners',
          currentColor: config.innerCornerColor,
          onTap: () => _openColorPicker(
            context,
            config.innerCornerColor,
            (color) => widget.onConfigurationChanged(
              config.copyWith(innerCornerColor: color),
            ),
          ),
        ),

        const SizedBox(height: 16),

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
          selected: {config.pixelShape},
          onSelectionChanged: (newSelection) {
            widget.onConfigurationChanged(
              config.copyWith(pixelShape: newSelection.first),
            );
          },
        ),

        const SizedBox(height: 16),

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
          selected: {config.cornerStyle},
          onSelectionChanged: (newSelection) {
            widget.onConfigurationChanged(
              config.copyWith(cornerStyle: newSelection.first),
            );
          },
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: _logoUrlController,
          decoration: const InputDecoration(
            labelText: 'Center Logo URL (optional)',
            border: OutlineInputBorder(),
          ),
          onChanged: (newUrl) {
            widget.onConfigurationChanged(
              config.copyWith(centerLogoUrl: newUrl.isEmpty ? null : newUrl),
            );
          },
        ),

        const SizedBox(height: 16),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Image Size'),
            Text('${config.imageSizeInPixels.toInt()} px'),
          ],
        ),
        Slider(
          value: config.imageSizeInPixels.toDouble(),
          min: 200,
          max: 800,
          divisions: 12,
          onChanged: (newValue) {
            widget.onConfigurationChanged(
              config.copyWith(imageSizeInPixels: newValue.toInt()),
            );
          },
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
