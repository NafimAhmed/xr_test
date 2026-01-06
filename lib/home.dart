


import 'package:flutter/material.dart';

import 'native_ar.dart';


class XrTestPage extends StatefulWidget {
  const XrTestPage({super.key});

  @override
  State<XrTestPage> createState() => _XrTestPageState();
}

class _XrTestPageState extends State<XrTestPage> {
  // ✅ Static test data (replace with your own)
  static const String testModelUrl =
      'https://your-cdn.com/models/chair.glb'; // TODO: replace

  static const String testAssetPath =
      'assets/models/chair.glb'; // TODO: add in pubspec if used

  double _scale = 1.0;
  bool _preferOnlineUrl = true;
  bool _requireArCore = true;

  bool _busy = false;

  Future<void> _openAr() async {
    setState(() => _busy = true);
    try {
      final supported = await NativeAr.isArSupported();
      if (!supported) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('ARCore not supported on this device.')),
        );
        return;
      }

      await NativeAr.openArViewer(
        modelUrl: _preferOnlineUrl ? testModelUrl : null,
        assetPath: _preferOnlineUrl ? null : testAssetPath,
        scale: _scale,
        requireArCore: _requireArCore,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('XR Test (Static)'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Test Source',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),

                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Prefer Online Model URL'),
                    subtitle: Text(_preferOnlineUrl
                        ? testModelUrl
                        : testAssetPath),
                    value: _preferOnlineUrl,
                    onChanged: (v) => setState(() => _preferOnlineUrl = v),
                  ),

                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Require ARCore (native side check)'),
                    value: _requireArCore,
                    onChanged: (v) => setState(() => _requireArCore = v),
                  ),

                  const SizedBox(height: 8),
                  const Text(
                    'Default Scale',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Slider(
                    value: _scale,
                    min: 0.2,
                    max: 2.5,
                    divisions: 23,
                    label: _scale.toStringAsFixed(2),
                    onChanged: (v) => setState(() => _scale = v),
                  ),
                  Text('Scale: ${_scale.toStringAsFixed(2)}'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          ElevatedButton.icon(
            onPressed: _busy ? null : _openAr,
            icon: const Icon(Icons.view_in_ar),
            label: Text(_busy ? 'Opening…' : 'Open Native AR Viewer'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Notes:',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          const Text('• Native channel name: native_ar'),
          const Text('• Method: openArViewer({modelUrl/assetPath, scale, requireArCore})'),
          const Text('• Method: isArSupported() -> bool'),
          const SizedBox(height: 10),
          const Text(
            'Tip: Floor detect হতে কয়েক সেকেন্ড লাগে। ফোন ধীরে ধীরে নাড়াও, তারপর tap করো।',
          ),
        ],
      ),
    );
  }
}
