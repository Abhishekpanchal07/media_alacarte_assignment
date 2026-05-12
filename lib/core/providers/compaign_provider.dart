import 'package:media_alacarte_assignment/core/di/di_setup.dart';
import 'package:media_alacarte_assignment/core/viewmodel/campaign_viewmodel.dart';
import 'package:provider/provider.dart';

class CampaignProvider {
  static ChangeNotifierProvider<CampaignViewmodel> provide() {
    return ChangeNotifierProvider<CampaignViewmodel>(
      create: (context) => getIt<CampaignViewmodel>(),
      //child: CampaignScreen(),
    );
  }
}