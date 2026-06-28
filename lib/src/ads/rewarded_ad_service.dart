import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';

enum SaveAdDecision { proceedWithoutAd, proceedAfterAd, blockForOffline }

class RewardedAdService {
  RewardedAdService({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  RewardedAd? _rewardedAd;
  bool _initializing = false;
  bool _isShowing = false;
  int _eligibleSaveCount = 0;

  String get _adUnitId {
    if (Platform.isIOS) {
      return AdConfig.iosRewardedUnitId;
    }
    return AdConfig.androidRewardedUnitId;
  }

  bool get _adsEnabled {
    if (!AdConfig.enabled) {
      return false;
    }
    return _adUnitId.isNotEmpty;
  }

  Future<void> initialize() async {
    if (!_adsEnabled || _initializing) {
      return;
    }
    _initializing = true;
    try {
      await MobileAds.instance.initialize();
      await _loadRewardedAd();
    } finally {
      _initializing = false;
    }
  }

  Future<SaveAdDecision> handleEligibleSave() async {
    if (!_adsEnabled) {
      return SaveAdDecision.proceedWithoutAd;
    }

    final connectivityResult = await _connectivity.checkConnectivity();
    final isOffline = connectivityResult.every(
      (result) => result == ConnectivityResult.none,
    );
    if (isOffline) {
      return SaveAdDecision.blockForOffline;
    }

    _eligibleSaveCount += 1;
    final shouldShowNow =
        _eligibleSaveCount == 1 ||
        (_eligibleSaveCount > 1 && (_eligibleSaveCount - 1) % 3 == 0);

    if (!shouldShowNow) {
      if (_rewardedAd == null) {
        unawaited(_loadRewardedAd());
      }
      return SaveAdDecision.proceedWithoutAd;
    }

    if (_rewardedAd == null || _isShowing) {
      unawaited(_loadRewardedAd());
      return SaveAdDecision.proceedWithoutAd;
    }

    final ad = _rewardedAd;
    _rewardedAd = null;
    _isShowing = true;

    final completer = Completer<SaveAdDecision>();
    ad!.fullScreenContentCallback = FullScreenContentCallback<RewardedAd>(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _isShowing = false;
        if (!completer.isCompleted) {
          completer.complete(SaveAdDecision.proceedAfterAd);
        }
        unawaited(_loadRewardedAd());
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _isShowing = false;
        if (!completer.isCompleted) {
          completer.complete(SaveAdDecision.proceedWithoutAd);
        }
        unawaited(_loadRewardedAd());
      },
    );

    ad.show(onUserEarnedReward: (_, reward) {});

    return completer.future.timeout(
      const Duration(seconds: 12),
      onTimeout: () {
        _isShowing = false;
        unawaited(_loadRewardedAd());
        return SaveAdDecision.proceedWithoutAd;
      },
    );
  }

  Future<void> _loadRewardedAd() async {
    if (!_adsEnabled || _rewardedAd != null) {
      return;
    }
    final completer = Completer<void>();
    RewardedAd.load(
      adUnitId: _adUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          if (!completer.isCompleted) {
            completer.complete();
          }
        },
        onAdFailedToLoad: (_) {
          if (!completer.isCompleted) {
            completer.complete();
          }
        },
      ),
    );
    await completer.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () {},
    );
  }

  void dispose() {
    _rewardedAd?.dispose();
    _rewardedAd = null;
  }
}
