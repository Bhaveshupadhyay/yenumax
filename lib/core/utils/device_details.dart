import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

class DeviceDetails{
  static final _info = DeviceInfoPlugin();
  
  static Future<String?> getDeviceId() async {
    String? rawId;

    if (Platform.isAndroid) {
      final android = await _info.androidInfo;
      rawId = android.id;
    } else if (Platform.isIOS) {
      final ios = await _info.iosInfo;
      rawId = ios.identifierForVendor;
    } else {
      return null;
    }

    if (rawId == null) return null;

    // Sanitize: only allow alphanumeric and dashes
    String sanitized = rawId.replaceAll(RegExp(r'[^a-zA-Z0-9-]'), '-');

    // Ensure minimum 9 characters
    if (sanitized.length < 9) {
      // Pad with the hash code of the original ID to maintain uniqueness
      final padding = rawId.hashCode.abs().toString();
      sanitized = '$sanitized-$padding';
      // If still less than 9, pad with more dashes and characters
      while (sanitized.length < 9) {
        sanitized += '-${DateTime.now().millisecondsSinceEpoch % 1000}';
      }
    }

    return sanitized;
  }

  static Future<String?> getDeviceName() async {
    if (Platform.isAndroid) {
      final android = await _info.androidInfo;
      return android.model; // e.g., "Pixel 6"
    } else if (Platform.isIOS) {
      final ios = await _info.iosInfo;
      return ios.name; // e.g., "John’s iPhone"
    } else {
      final generic = await _info.deviceInfo;
      return generic.data['model']?.toString();
    }
  }
}