import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class ScanTab extends StatefulWidget {
  const ScanTab({super.key});

  @override
  State<ScanTab> createState() => _ScanTabState();
}

class _ScanTabState extends State<ScanTab> {
  final MobileScannerController _controller = MobileScannerController();
  String? _scannedData;
  bool _isScanning = true;
  bool _isTorchOn = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_scannedData != null || !_isScanning) return;

    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isNotEmpty) {
      final String? code = barcodes.first.rawValue;
      if (code != null) {
        setState(() {
          _scannedData = code;
          _isScanning = false;
        });
        _controller.stop();
        _saveToHistory(code);
        HapticFeedback.heavyImpact(); // Phone vibrates on scan
      }
    }
  }

  Future<void> _saveToHistory(String code) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> history = prefs.getStringList('scan_history') ?? [];
    if (!history.contains(code)) {
      history.insert(0, code);
      await prefs.setStringList('scan_history', history);
    }
  }

  void _resetScanner() {
    setState(() {
      _scannedData = null;
      _isScanning = true;
    });
    _controller.start();
  }

  Future<void> _openLink() async {
    if (_scannedData == null) return;
    final Uri? url = Uri.tryParse(_scannedData!);
    if (url != null) {
      try {
        await launchUrl(url, mode: LaunchMode.platformDefault);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Could not open link.')));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Stack(
      children: [
        // 1. The Camera Feed
        MobileScanner(controller: _controller, onDetect: _onDetect),

        // 2. The Dark Scrim Overlay
        if (_isScanning) Container(color: Colors.black.withValues(alpha: 0.4)),

        // 3. Top Controls (Flash & Flip)
        if (_isScanning)
          Positioned(
            top: 24,
            left: 24,
            right: 24,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _CameraButton(
                  icon: _isTorchOn ? Icons.flash_on : Icons.flash_off,
                  onPressed: () {
                    _controller.toggleTorch();
                    setState(() => _isTorchOn = !_isTorchOn);
                  },
                ),
                _CameraButton(
                  icon: Icons.flip_camera_ios,
                  onPressed: () => _controller.switchCamera(),
                ),
              ],
            ),
          ),

        // 4. The Center Target Box
        if (_isScanning)
          const Center(
            child: SizedBox(width: 250, height: 250, child: ScannerOverlay()),
          ),

        // 5. The Bottom Result Card (Floating)
        if (!_isScanning && _scannedData != null)
          Positioned(
            bottom: 32,
            left: 24,
            right: 24,
            child: Card(
              elevation: 8,
              shadowColor: Colors.black54,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.link, size: 16, color: colors.primary),
                            const SizedBox(width: 8),
                            Text(
                              'SCANNED',
                              style: TextStyle(
                                color: colors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.refresh),
                          onPressed: _resetScanner,
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _scannedData!,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 14,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(text: _scannedData!),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Copied!')),
                              );
                            },
                            icon: const Icon(Icons.copy),
                            label: const Text('Copy'),
                          ),
                        ),
                        if (_scannedData!.startsWith('http')) ...[
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _openLink,
                              icon: const Icon(Icons.open_in_new),
                              label: const Text('Open'),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// Custom widget to draw the 4 corner brackets
class ScannerOverlay extends StatelessWidget {
  const ScannerOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    const double borderWidth = 4.0;
    const double cornerSize = 32.0;

    return Stack(
      children: [
        // Top Left
        Positioned(
          top: 0,
          left: 0,
          child: Container(
            width: cornerSize,
            height: cornerSize,
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: primaryColor, width: borderWidth),
                left: BorderSide(color: primaryColor, width: borderWidth),
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
              ),
            ),
          ),
        ),
        // Top Right
        Positioned(
          top: 0,
          right: 0,
          child: Container(
            width: cornerSize,
            height: cornerSize,
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: primaryColor, width: borderWidth),
                right: BorderSide(color: primaryColor, width: borderWidth),
              ),
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(12),
              ),
            ),
          ),
        ),
        // Bottom Left
        Positioned(
          bottom: 0,
          left: 0,
          child: Container(
            width: cornerSize,
            height: cornerSize,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: primaryColor, width: borderWidth),
                left: BorderSide(color: primaryColor, width: borderWidth),
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
              ),
            ),
          ),
        ),
        // Bottom Right
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            width: cornerSize,
            height: cornerSize,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: primaryColor, width: borderWidth),
                right: BorderSide(color: primaryColor, width: borderWidth),
              ),
              borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Reusable circular camera button
class _CameraButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _CameraButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.5),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white),
      ),
    );
  }
}
