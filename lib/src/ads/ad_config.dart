import 'package:flutter/foundation.dart';

class AdConfig {
  static const bool enabled = true;

  static String get iosAppId {
    if (kReleaseMode) {
      return '';
    }
    return 'ca-app-pub-3940256099942544~1458002511';
  }

  static String get androidAppId {
    if (kReleaseMode) {
      return '';
    }
    return 'ca-app-pub-3940256099942544~3347511713';
  }

  static String get iosRewardedUnitId {
    if (kReleaseMode) {
      return '';
    }
    return 'ca-app-pub-3940256099942544/1712485313';
  }

  static String get androidRewardedUnitId {
    if (kReleaseMode) {
      return '';
    }
    return 'ca-app-pub-3940256099942544/5224354917';
  }
}
