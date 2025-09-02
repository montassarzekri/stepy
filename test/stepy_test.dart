import 'package:flutter_test/flutter_test.dart';
import 'package:stepy/stepy.dart';
import 'package:stepy/stepy_platform_interface.dart';
import 'package:stepy/stepy_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockStepyPlatform
    with MockPlatformInterfaceMixin
    implements StepyPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final StepyPlatform initialPlatform = StepyPlatform.instance;

  test('$MethodChannelStepy is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelStepy>());
  });

  test('getPlatformVersion', () async {
    Stepy stepyPlugin = Stepy();
    MockStepyPlatform fakePlatform = MockStepyPlatform();
    StepyPlatform.instance = fakePlatform;

    expect(await stepyPlugin.getPlatformVersion(), '42');
  });
}
