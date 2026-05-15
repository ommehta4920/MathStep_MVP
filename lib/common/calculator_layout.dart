import 'package:flutter/material.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../core/widgets/custom_app_bar.dart';

class CalculatorLayout extends StatefulWidget {
  final String title;
  final Widget inputSection;
  final String result;
  final List<String> steps;
  final VoidCallback onCalculate;
  final VoidCallback onClear;
  final bool showButtons;

  const CalculatorLayout({
    super.key,
    required this.title,
    required this.inputSection,
    required this.result,
    required this.steps,
    required this.onCalculate,
    required this.onClear,
    this.showButtons = true,
  });

  @override
  State<CalculatorLayout> createState() => _CalculatorLayoutState();
}

class _CalculatorLayoutState extends State<CalculatorLayout> {
  // BannerAd? _bannerAd;
  // bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();

    // _bannerAd = BannerAd(
    //     adUnitId: "ca-app-pub-3940256099942544/6300978111", //  Replace with real ID later
    //   size: AdSize.banner,
    //   request: const AdRequest(),
    //   listener: BannerAdListener(
    //     onAdLoaded: (_) {
    //       setState(() => _isAdLoaded = true);
    //     },
    //     onAdFailedToLoad: (ad, error) {
    //       ad.dispose();
    //       _isAdLoaded = false;
    //     },
    //   ),
    // )..load();
  }

  @override
  void dispose() {
    // _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.title),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          12,
          16,
          MediaQuery.of(context).padding.bottom + 12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  INPUT SECTION
            widget.inputSection,

            const SizedBox(height: 18),

            //  BUTTONS
            if (widget.showButtons) ...[
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: widget.onCalculate,
                      style: ElevatedButton.styleFrom(
                        padding:
                        const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor:
                        Theme.of(context).colorScheme.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "Calculate",
                        style: TextStyle(
                          fontSize: 16,
                          color: Theme.of(context)
                              .colorScheme
                              .onPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: widget.onClear,
                      style: OutlinedButton.styleFrom(
                        padding:
                        const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(
                          color: Theme.of(context)
                              .colorScheme
                              .primary,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Clear",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ] else
              const SizedBox.shrink(),

            // RESULT
            if (widget.result.isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        widget.result,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              //  BANNER AD (ONLY WHEN RESULT IS SHOWN)
              /*if (_isAdLoaded && _bannerAd != null)
                Center(
                  child: SizedBox(
                    width: _bannerAd!.size.width.toDouble(),
                    height: _bannerAd!.size.height.toDouble(),
                    child: AdWidget(ad: _bannerAd!),
                  ),
                ),*/

              // const SizedBox(height: 8),
            ],

            // 🔹 STEPS
            if (widget.steps.isNotEmpty)
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: Row(
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      color:
                      Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "View Steps",
                      style:
                      TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                children: widget.steps.map((step) {
                  return Container(
                    width: double.infinity,
                    margin:
                    const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withOpacity(0.06),
                      borderRadius:
                      BorderRadius.circular(8),
                    ),
                    child: Text(step),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}