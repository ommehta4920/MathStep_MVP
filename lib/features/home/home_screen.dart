import 'package:flutter/material.dart';

import '../arithmetic/arithmetic_screen.dart';
import '../divisibility/divisibility_screen.dart';
import '../prime_factor/prime_factor_screen.dart';
import '../gcd_lcm/gcd_lcm_screen.dart';
import '../fraction/fraction_screen.dart';
import '../modulo/modulo_screen.dart';
import '../percentage/percentage_screen.dart';
import '../discount/discount_screen.dart';

import '../../core/widgets/custom_app_bar.dart';
import '../../core/constants/solve_mode.dart';
import '../../core/providers/solve_mode_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> calculators = const [
    {"title": "Arithmetic", "icon": Icons.calculate},
    {"title": "Percentage", "icon": Icons.percent},
    {"title": "Fraction", "icon": Icons.pie_chart},
    {"title": "GCD & LCM", "icon": Icons.functions},
    {"title": "Prime Factor", "icon": Icons.account_tree},
    {"title": "Modulo", "icon": Icons.loop},
    {"title": "Divisibility", "icon": Icons.rule},
    {"title": "Discount", "icon": Icons.local_offer},
  ];

  void _navigate(BuildContext context, int index) {
    Widget screen;

    switch (index) {
      case 0:
        screen = const ArithmeticScreen();
        break;
      case 1:
        screen = const PercentageScreen();
        break;
      case 2:
        screen = const FractionScreen();
        break;
      case 3:
        screen = const GcdLcmScreen();
        break;
      case 4:
        screen = const PrimeFactorScreen();
        break;
      case 5:
        screen = const ModuloScreen();
        break;
      case 6:
        screen = const DivisibilityScreen();
        break;
      case 7:
        screen = const DiscountScreen();
        break;
      default:
        return;
    }

    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, animation, __) => screen,
        transitionsBuilder: (_, animation, __, child) {
          final offsetAnimation = Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(animation);

          return SlideTransition(
            position: offsetAnimation,
            child: FadeTransition(
              opacity: animation,
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final color =
        Theme.of(context).colorScheme.primary;

    final bottomPadding =
        MediaQuery.of(context).padding.bottom;

    return Scaffold(

      appBar: const CustomAppBar(
        title: "Math Calculator Suite",
        showSettings: true,
      ),

      body: SafeArea(

        child: Padding(

          padding: EdgeInsets.fromLTRB(
            10,
            8,
            10,
            bottomPadding > 0 ? 6 : 10,
          ),

          child: Column(
            children: [

              // ================= MODE SELECTOR =================

              // ================= MODE SELECTOR =================

              ValueListenableBuilder<SolveMode>(

                valueListenable: solveModeNotifier,

                builder: (context, mode, _) {

                  return Container(

                    padding: const EdgeInsets.all(4),

                    decoration: BoxDecoration(

                      color:
                      Theme.of(context)
                          .colorScheme
                          .surfaceVariant,

                      borderRadius:
                      BorderRadius.circular(16),
                    ),

                    child: Column(
                      children: [

                        Row(
                          children: [

                            // QUICK MODE

                            Expanded(
                              child: GestureDetector(

                                onTap: () {
                                  solveModeNotifier.value =
                                      SolveMode.quick;
                                },

                                child: AnimatedContainer(

                                  duration:
                                  const Duration(
                                    milliseconds: 220,
                                  ),

                                  padding:
                                  const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),

                                  decoration: BoxDecoration(

                                    color:
                                    mode == SolveMode.quick
                                        ? color
                                        : Colors.transparent,

                                    borderRadius:
                                    BorderRadius.circular(12),
                                  ),

                                  child: Row(

                                    mainAxisAlignment:
                                    MainAxisAlignment.center,

                                    children: [

                                      Icon(
                                        Icons.flash_on,
                                        size: 18,

                                        color:
                                        mode == SolveMode.quick
                                            ? Colors.white
                                            : Colors.grey,
                                      ),

                                      const SizedBox(width: 5),

                                      Text(

                                        "Quick",

                                        style: TextStyle(

                                          fontSize: 14,

                                          fontWeight:
                                          FontWeight.w700,

                                          color:
                                          mode == SolveMode.quick
                                              ? Colors.white
                                              : Colors.grey.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 4),

                            // PREDICT MODE

                            Expanded(
                              child: GestureDetector(

                                onTap: () {
                                  solveModeNotifier.value =
                                      SolveMode.predict;
                                },

                                child: AnimatedContainer(

                                  duration:
                                  const Duration(
                                    milliseconds: 220,
                                  ),

                                  padding:
                                  const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),

                                  decoration: BoxDecoration(

                                    color:
                                    mode == SolveMode.predict
                                        ? Colors.orange
                                        : Colors.transparent,

                                    borderRadius:
                                    BorderRadius.circular(12),
                                  ),

                                  child: Row(

                                    mainAxisAlignment:
                                    MainAxisAlignment.center,

                                    children: [

                                      Icon(
                                        Icons.psychology,
                                        size: 18,

                                        color:
                                        mode == SolveMode.predict
                                            ? Colors.white
                                            : Colors.grey,
                                      ),

                                      const SizedBox(width: 5),

                                      Text(

                                        "Predict",

                                        style: TextStyle(

                                          fontSize: 14,

                                          fontWeight:
                                          FontWeight.w700,

                                          color:
                                          mode == SolveMode.predict
                                              ? Colors.white
                                              : Colors.grey.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        AnimatedSwitcher(

                          duration: const Duration(milliseconds: 250),

                          child: Text(

                            mode == SolveMode.quick
                                ? "Quick Mode for Instant answers with full solutions"
                                : "Predict Mode for Solve interactively using MCQs",

                            key: ValueKey(mode),

                            textAlign: TextAlign.center,

                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 10),

              // ================= GRID =================

              Expanded(

                child: GridView.builder(

                  padding: EdgeInsets.zero,

                  physics:
                  const NeverScrollableScrollPhysics(),

                  itemCount: calculators.length,

                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(

                    crossAxisCount: 2,

                    crossAxisSpacing: 10,

                    mainAxisSpacing: 10,

                    childAspectRatio: 1.22,
                  ),

                  itemBuilder: (context, index) {
                    return _buildCard(context, index);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, int index) {
    final color = Theme.of(context).colorScheme.primary;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _navigate(context, index),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        color.withValues(alpha: 0.7),
                        color,
                      ],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    calculators[index]["icon"],
                    size: 28,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  calculators[index]["title"],
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}