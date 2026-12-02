import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'package:flutter/services.dart';

import 'package:shared_preferences/shared_preferences.dart';

class ScanTab extends StatefulWidget {
  const ScanTab({super.key});

  @override
  State<ScanTab> createState() => _ScanTabState();
}

class _ScanTabState extends State<ScanTab> {
  final MobileScannerController _controller = MobileScannerController();

  String? _scannedData;
  bool _isScanning = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    final List<Barcode> barcodes = capture.barcodes;

    if (barcodes.isNotEmpty && _isScanning) {
      final String? code = barcodes.first.rawValue;
      if (code != null) {
        setState(() {
          _scannedData = code;
          _isScanning = false;
        });
        _controller.stop();

        _saveToHistory(code);
      }
    }
  }

  void _resetScanner() {
    setState(() {
      _scannedData = null;
      _isScanning = true;
    });
    _controller.start();
  }

  Future<void> _saveToHistory(String code) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> history = prefs.getStringList('scan_history') ?? [];

    if (!history.contains(code)) {
      history.insert(0, code);
      await prefs.setStringList('scan_history', history);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              MobileScanner(controller: _controller, onDetect: _onDetect),
              Positioned(
                top: 16,
                right: 16,
                child: Column(
                  children: [
                    FloatingActionButton(
                      heroTag: 'flash',
                      backgroundColor: Colors.black54,
                      onPressed: () {
                        _controller.toggleTorch();
                      },
                      child: const Icon(Icons.flash_on, color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                    FloatingActionButton(
                      heroTag: 'flip',
                      backgroundColor: Colors.black54,
                      onPressed: () {
                        _controller.switchCamera();
                      },
                      child: const Icon(
                        Icons.flip_camera_android,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        Container(
          padding: const EdgeInsets.all(16.0),
          color: Colors.black87,
          width: double.infinity,
          child: Column(
            children: [
              if (_scannedData == null)
                const Text(
                  'Point your camera at a QR Code',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                )
              else ...[
                Text(
                  'Result: $_scannedData',
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: _scannedData!));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Copied to Clipboard!')),
                        );
                      },
                      icon: const Icon(Icons.copy),
                      label: const Text('Copy'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: _resetScanner,
                      child: const Text('Scan Again'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
