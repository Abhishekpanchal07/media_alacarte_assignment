import 'package:media_alacarte_assignment/core/providers/bottom_nav_provider.dart';
import 'package:media_alacarte_assignment/core/providers/compaign_detail_provider.dart';
import 'package:media_alacarte_assignment/core/providers/compaign_provider.dart';

final providers = [
    CampaignProvider.provide(),
    BottomNavProvider.provide(),
    CompaignDetailProvider.provide(),
];
