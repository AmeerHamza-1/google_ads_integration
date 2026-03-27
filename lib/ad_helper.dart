import 'dart:io';

class AdHelper {
  static String homeBannerId() {
    if (Platform.isAndroid) {
      return "ca-app-pub-3940256099942544/6300978111";
      // 'ca-app-pub-1743542069861670/5666993981';
    } else {
      // adunit id for ios ads
      return "";
    }
  }

  static String fullPageAd() {
    return "ca-app-pub-3940256099942544/1033173712";
  }
}
