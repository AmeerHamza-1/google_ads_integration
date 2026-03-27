import 'package:flutter/material.dart';
import 'package:google_admob/provider/ad_provider.dart';
import 'package:provider/provider.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final adProvider = Provider.of<AdProvider>(context, listen: false);
    adProvider.loadFullPageAd();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final adProvider = Provider.of<AdProvider>(context, listen: false);
        if (adProvider.isFullPageAdLoaded) {
          await adProvider.fullPageAd.show();
        }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Consumer<AdProvider>(
            builder: (context, adProvider, child) {
              return ElevatedButton(onPressed: () {}, child: Text("Back"));
            },
          ),
        ),
      ),
    );
  }
}
