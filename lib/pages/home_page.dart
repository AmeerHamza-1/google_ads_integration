import 'package:flutter/material.dart';
import 'package:google_admob/pages/second_page.dart';
import 'package:google_admob/provider/ad_provider.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    AdProvider adProvider = Provider.of<AdProvider>(context, listen: false);
    adProvider.loadhomePageBanner();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ad Mob Dashboard")),
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: Image.network(
              fit: BoxFit.contain,
              "https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcSqrhkdFO-me8p2D-J6j_MFk5HDkL6NHzhsEA1HPD01ArFFUKLF",
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SecondPage();
                  },
                ),
              );
            },
            child: Text("Second Page"),
          ),
        ],
      ),
      bottomNavigationBar: Consumer<AdProvider>(
        builder: (context, adProvider, child) {
          if (adProvider.isHomeBannerLoaded) {
            return SizedBox(
              height: adProvider.homePageBanner.size.height.toDouble(),
              width: adProvider.homePageBanner.size.width.toDouble(),
              child: AdWidget(ad: adProvider.homePageBanner),
            );
          } else {
            return SizedBox(
              height: adProvider.homePageBanner.size.height.toDouble(),
              width: adProvider.homePageBanner.size.width.toDouble(),
              child: Text("No ads "),
            );
          }
        },
      ),
    );
  }
}
