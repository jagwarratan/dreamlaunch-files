import 'package:flutter/material.dart';
import '../../core/responsive/responsive.dart';
import '../../core/navigation/nav_destination.dart';
import '../../widgets/home/hero_section.dart';
import '../../widgets/home/quick_market_check_section.dart';
import '../../widgets/home/market_snapshot_section.dart';
import '../../widgets/home/how_it_works_section.dart';
import '../../widgets/home/net_return_usp_section.dart';
import '../../widgets/home/final_cta_section.dart';

/// MandiMitra — Redesigned Product-First Landing / Home Page
/// Communicates price discovery, transport estimation, and net return calculation for farmers.
class HomeScreen extends StatefulWidget {
  final ValueChanged<NavDestination>? onNavigateToDestination;

  const HomeScreen({
    super.key,
    this.onNavigateToDestination,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  void _navigateToMarkets() {
    if (widget.onNavigateToDestination != null) {
      widget.onNavigateToDestination!(NavDestination.markets);
    }
  }

  void _navigateToCompare() {
    if (widget.onNavigateToDestination != null) {
      widget.onNavigateToDestination!(NavDestination.compare);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.screenPadding(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1200),
            padding: EdgeInsets.symmetric(horizontal: padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // SECTION 1 — HERO / PRODUCT INTRO
                HeroSection(
                  onExploreTap: _navigateToMarkets,
                  onCompareTap: _navigateToCompare,
                ),

                const Divider(),

                // SECTION 2 — QUICK MARKET CHECK
                const QuickMarketCheckSection(),

                const Divider(),

                // SECTION 3 — MARKET SNAPSHOT
                MarketSnapshotSection(
                  onExploreTap: _navigateToMarkets,
                ),

                const Divider(),

                // SECTION 4 — NET RETURN USP
                const NetReturnUspSection(),

                const Divider(),

                // SECTION 5 — HOW MANDIMITRA WORKS
                const HowItWorksSection(),

                const Divider(),

                // SECTION 6 — FINAL CTA
                FinalCtaSection(
                  onExploreTap: _navigateToMarkets,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
