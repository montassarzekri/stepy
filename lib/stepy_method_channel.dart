import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'stepy_platform_interface.dart';

/// An implementation of [StepyPlatform] that uses method channels.
class MethodChannelStepy extends StepyPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('stepy');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
