


import 'dart:io';
import 'package:flutter/services.dart';

class NativeAr {
  NativeAr._();

  static const MethodChannel _ch = MethodChannel('native_ar');

  static Future<void> openArViewer({
    String? modelUrl,
    String? assetPath,
    double scale = 1.0,
    bool requireArCore = true,
  }) async {
    if (!Platform.isAndroid) {
      throw UnsupportedError('AR viewer is Android-only (ARCore).');
    }

    if ((modelUrl == null || modelUrl.trim().isEmpty) &&
        (assetPath == null || assetPath.trim().isEmpty)) {
      throw ArgumentError('Provide modelUrl or assetPath.');
    }

    await _ch.invokeMethod('openArViewer', {
      'modelUrl': (modelUrl != null && modelUrl.trim().isNotEmpty)
          ? modelUrl.trim()
          : null,
      'assetPath': (assetPath != null && assetPath.trim().isNotEmpty)
          ? assetPath.trim()
          : null,
      'scale': scale,
      'requireArCore': requireArCore,
    });
  }

  static Future<bool> isArSupported() async {
    if (!Platform.isAndroid) return false;
    final supported = await _ch.invokeMethod<bool>('isArSupported');
    return supported ?? false;
  }
}
