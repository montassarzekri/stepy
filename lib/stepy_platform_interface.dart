import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'stepy_method_channel.dart';

abstract class StepyPlatform extends PlatformInterface {
  /// Constructs a StepyPlatform.
  StepyPlatform() : super(token: _token);

  static final Object _token = Object();

  static StepyPlatform _instance = MethodChannelStepy();

  /// The default instance of [StepyPlatform] to use.
  ///
  /// Defaults to [MethodChannelStepy].
  static StepyPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [StepyPlatform] when
  /// they register themselves.
  static set instance(StepyPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
