import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/core/viewmodel/campaign_viewmodel.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/compaign_screen.dart';
import 'package:provider/provider.dart';

import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/viewmodel/bottom_nav_viewmodel.dart';
import 'package:media_alacarte_assignment/views/bottom_nav_bar/bottom_nav_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  /// APP BAR TITLES
  static const List<String> appBarTitles = [
    "Campaign List",
    "Spend Summary",
    "Alerts",
    "Profile",
  ];

  /// SCREENS
  static const List<Widget> screens = [
    CampaignsScreen(),

    Center(
      child: Text(
        "Spend Summary Screen",
        style: TextStyle(color: ColorConstants.whiteColor),
      ),
    ),

    Center(
      child: Text(
        "Alerts Screen",
        style: TextStyle(color: ColorConstants.whiteColor),
      ),
    ),

    Center(
      child: Text(
        "Profile Screen",
        style: TextStyle(color: ColorConstants.whiteColor),
      ),
    ),
  ];

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late CampaignViewmodel _campaignViewmodel;
  @override
  void initState() {
    _campaignViewmodel = context.read<CampaignViewmodel>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Fetch campaign list when the screen is initialized
      _campaignViewmodel.fetchCampaignList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Selector<BottomNavViewmodel, int>(
      selector: (_, provider) => provider.selectedIndex,
      builder: (context, selectedIndex, child) {
        return Scaffold(
          backgroundColor: ColorConstants.scaffoldBackgroundColor,

          /// APP BAR
          appBar: AppBar(
            backgroundColor: ColorConstants.backgroundDarkColor,
            elevation: 0,
            leading: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.menu_rounded,
                color: ColorConstants.whiteColor,
                size: 32,
              ),
            ),
            title: ResponsiveText(
              HomeScreen.appBarTitles[selectedIndex],
              style: textTheme.displaySmall?.copyWith(
                color: ColorConstants.whiteColor,
                fontSize: 18,
              ),
            ),
          ),

          /// BODY
          body: HomeScreen.screens[selectedIndex],

          /// BOTTOM NAVIGATION
          bottomNavigationBar: const BottomNavBar(),
        );
      },
    );
  }
}
