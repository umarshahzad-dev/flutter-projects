import 'package:material_ui/material_ui.dart';

enum PixelShape { circularDots, smoothBlobs, sharpSquares }

enum CornerStyle { sharpSquare, extraRounded, roundDot }

enum QrContentType { text, wifi, contact }

/// The core model holding the state and formatting logic for a QR Code.
class QrConfiguration {
  final QrContentType contentType;

  final String qrContentText;

  final String wifiNetworkName;
  final String wifiPassword;
  final String wifiSecurityType;

  final String contactFullName;
  final String contactPhoneNumber;
  final String contactEmailAddress;

  final int imageSizeInPixels;
  final Color canvasBackgroundColor;
  final Color pixelColor;
  final Color outerCornerColor;
  final Color innerCornerColor;
  final PixelShape pixelShape;
  final CornerStyle cornerStyle;
  final double quietZonePadding;
  final String? centerLogoUrl;
  final double logoSizeScale;

  const QrConfiguration({
    this.contentType = QrContentType.text,
    this.qrContentText = 'https://flutter.dev',
    this.wifiNetworkName = 'MyWiFi',
    this.wifiPassword = '',
    this.wifiSecurityType = 'WPA',
    this.contactFullName = 'John Doe',
    this.contactPhoneNumber = '+1234567890',
    this.contactEmailAddress = 'john@example.com',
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

  /// Converts the UI fields into the raw string format that QR scanners recognize.
  /// Examples: standard URLs, WIFI:T:WPA;S:Network;P:Password;;, or vCards.
  String get formattedQrData {
    switch (contentType) {
      case QrContentType.text:
        return qrContentText.trim().isEmpty ? ' ' : qrContentText.trim();
      case QrContentType.wifi:
        if (wifiSecurityType == 'nopass') {
          return 'WIFI:T:nopass;S:$wifiNetworkName;;';
        }
        return 'WIFI:T:$wifiSecurityType;S:$wifiNetworkName;P:$wifiPassword;;';
      case QrContentType.contact:
        return 'BEGIN:VCARD\n'
            'VERSION:3.0\n'
            'FN:$contactFullName\n'
            'TEL:$contactPhoneNumber\n'
            'EMAIL:$contactEmailAddress\n'
            'END:VCARD';
    }
  }

  QrConfiguration copyWith({
    QrContentType? contentType,
    String? qrContentText,
    String? wifiNetworkName,
    String? wifiPassword,
    String? wifiSecurityType,
    String? contactFullName,
    String? contactPhoneNumber,
    String? contactEmailAddress,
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
      contentType: contentType ?? this.contentType,
      qrContentText: qrContentText ?? this.qrContentText,
      wifiNetworkName: wifiNetworkName ?? this.wifiNetworkName,
      wifiPassword: wifiPassword ?? this.wifiPassword,
      wifiSecurityType: wifiSecurityType ?? this.wifiSecurityType,
      contactFullName: contactFullName ?? this.contactFullName,
      contactPhoneNumber: contactPhoneNumber ?? this.contactPhoneNumber,
      contactEmailAddress: contactEmailAddress ?? this.contactEmailAddress,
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

  Map<String, dynamic> toJson() {
    return {
      'contentType': contentType.name,
      'qrContentText': qrContentText,
      'wifiNetworkName': wifiNetworkName,
      'wifiPassword': wifiPassword,
      'wifiSecurityType': wifiSecurityType,
      'contactFullName': contactFullName,
      'contactPhoneNumber': contactPhoneNumber,
      'contactEmailAddress': contactEmailAddress,
      'imageSizeInPixels': imageSizeInPixels,
      'canvasBackgroundColor': canvasBackgroundColor.toARGB32(),
      'pixelColor': pixelColor.toARGB32(),
      'outerCornerColor': outerCornerColor.toARGB32(),
      'innerCornerColor': innerCornerColor.toARGB32(),
      'pixelShape': pixelShape.name,
      'cornerStyle': cornerStyle.name,
      'quietZonePadding': quietZonePadding,
      'centerLogoUrl': centerLogoUrl,
      'logoSizeScale': logoSizeScale,
    };
  }

  factory QrConfiguration.fromJson(Map<String, dynamic> json) {
    return QrConfiguration(
      contentType: QrContentType.values.firstWhere(
        (e) => e.name == json['contentType'],
        orElse: () => QrContentType.text,
      ),
      qrContentText: json['qrContentText'] ?? 'https://flutter.dev',
      wifiNetworkName: json['wifiNetworkName'] ?? 'MyWiFi',
      wifiPassword: json['wifiPassword'] ?? '',
      wifiSecurityType: json['wifiSecurityType'] ?? 'WPA',
      contactFullName: json['contactFullName'] ?? 'John Doe',
      contactPhoneNumber: json['contactPhoneNumber'] ?? '+1234567890',
      contactEmailAddress: json['contactEmailAddress'] ?? 'john@example.com',
      imageSizeInPixels: json['imageSizeInPixels'] ?? 320,
      canvasBackgroundColor: Color(json['canvasBackgroundColor'] ?? 0xFFFFFFFF),
      pixelColor: Color(json['pixelColor'] ?? 0xFF000000),
      outerCornerColor: Color(json['outerCornerColor'] ?? 0xFF000000),
      innerCornerColor: Color(json['innerCornerColor'] ?? 0xFF000000),
      pixelShape: PixelShape.values.firstWhere(
        (e) => e.name == json['pixelShape'],
        orElse: () => PixelShape.circularDots,
      ),
      cornerStyle: CornerStyle.values.firstWhere(
        (e) => e.name == json['cornerStyle'],
        orElse: () => CornerStyle.extraRounded,
      ),
      quietZonePadding: (json['quietZonePadding'] as num?)?.toDouble() ?? 4.0,
      centerLogoUrl: json['centerLogoUrl'],
      logoSizeScale: (json['logoSizeScale'] as num?)?.toDouble() ?? 0.2,
    );
  }
}
