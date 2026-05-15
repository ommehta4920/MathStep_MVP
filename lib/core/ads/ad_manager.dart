import 'package:google_mobile_ads/google_mobile_ads.dart';

const bool adsEnabled = false;

class AdManager {
  static int _counter = 0;
  static InterstitialAd? _interstitialAd;

  /// Load Ad
  static void loadInterstitial() {

    // Disable ads completely
    if (!adsEnabled) return;

    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712',
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
        },
      ),
    );
  }

  /// Show every 5 clicks
  static void showAdIfNeeded() {

    // Disable ads completely
    if (!adsEnabled) return;

    _counter++;

    if (_counter % 5 == 0 && _interstitialAd != null) {
      _interstitialAd!.show();
      _interstitialAd = null;

      // Load next ad
      loadInterstitial();
    }
  }
}