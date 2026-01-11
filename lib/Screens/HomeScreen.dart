import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timelessgem/Pages/BestSellingSection.dart';
import 'package:timelessgem/Pages/FooterSection.dart';
import 'package:timelessgem/Pages/HeroSection.dart';
import 'package:timelessgem/Pages/LauchedProductsSection.dart';
import 'package:timelessgem/Pages/OurMissionSection.dart';
import 'package:timelessgem/Pages/TodaysOfferSection.dart';
import 'package:timelessgem/Pages/TypesOfWatchesSection.dart';

class Homescreen extends StatefulWidget{
  const Homescreen({super.key});
  @override
  State<Homescreen> createState() => _HomescreenState();
}
class _HomescreenState extends State<Homescreen> with AutomaticKeepAliveClientMixin{
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // FULL SCREEN HERO
        SliverFillViewport(
          delegate: SliverChildListDelegate(
            [
              HeroSection(),
            ],
          ),
        ),

        // CONTENT AFTER SCROLL
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Lauchedproducts()
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Bestsellingsection(),
          )
        ),
        SliverFillViewport(
            delegate: SliverChildListDelegate(
            [
              Ourmissionsection()
            ]
          )
        ),
        SliverToBoxAdapter(
          child: Typesofwatchessection(),
        ),
        SliverToBoxAdapter(
          child: Todaysoffersection(),
        ),
        SliverToBoxAdapter(
          child: Footersection(),
        )
      ],
    );
  }
}

