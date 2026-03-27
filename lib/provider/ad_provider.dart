import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_admob/ad_helper.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdProvider with ChangeNotifier {
  late BannerAd homePageBanner;
  bool isHomeBannerLoaded = false;

  late InterstitialAd fullPageAd;
  bool isFullPageAdLoaded = false;

  void loadhomePageBanner() {
    homePageBanner = BannerAd(
      size: AdSize.banner,
      adUnitId: AdHelper.homeBannerId(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          log("HomePage Ad Loaded");
          isHomeBannerLoaded = true;
          notifyListeners();
        },
        onAdClosed: (ad) {
          homePageBanner.dispose();
          isHomeBannerLoaded = false;
          notifyListeners();
        },
        onAdFailedToLoad: (ad, err) {
          log(err.toString());
          isHomeBannerLoaded = false;
          notifyListeners();
        },
      ),
      request: AdRequest(),
    );
    homePageBanner.load();
    notifyListeners();
  }

  void loadFullPageAd() async {
    await InterstitialAd.load(
      adUnitId: AdHelper.fullPageAd(),
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          fullPageAd = ad;
          isFullPageAdLoaded = true;
          notifyListeners();
        },
        onAdFailedToLoad: (err) {
          log(err.toString());
          isFullPageAdLoaded = false;
          notifyListeners();
        },
      ),
    );
  }
}
