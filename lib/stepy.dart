
import 'stepy_platform_interface.dart';

class Stepy {
  Future<String?> getPlatformVersion() {
    return StepyPlatform.instance.getPlatformVersion();
  }
}
