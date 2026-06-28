import 'package:flutter/widgets.dart';

import 'rewarded_ad_service.dart';

class AdScope extends InheritedWidget {
  const AdScope({required this.service, required super.child, super.key});

  final RewardedAdService service;

  static RewardedAdService of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AdScope>();
    assert(scope != null, 'AdScope is missing in the widget tree.');
    return scope!.service;
  }

  @override
  bool updateShouldNotify(AdScope oldWidget) => service != oldWidget.service;
}
