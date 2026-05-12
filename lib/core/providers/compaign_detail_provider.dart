import 'package:media_alacarte_assignment/core/viewmodel/campaign_detail_viewmodel.dart';
import 'package:media_alacarte_assignment/core/di/di_setup.dart';
import 'package:provider/provider.dart';

class CompaignDetailProvider {
  static ChangeNotifierProvider<CompaignDetailViewModel> provide() {
    return ChangeNotifierProvider<CompaignDetailViewModel>(
      create: (context) => getIt<CompaignDetailViewModel>(),
      //child: CampaignScreen(),
    );
  }
}