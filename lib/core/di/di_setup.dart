import 'package:get_it/get_it.dart';
import 'package:media_alacarte_assignment/core/viewmodel/bottom_nav_viewmodel.dart';
import 'package:media_alacarte_assignment/core/viewmodel/campaign_detail_viewmodel.dart';
import 'package:media_alacarte_assignment/core/viewmodel/campaign_viewmodel.dart';
final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton<CampaignViewmodel>(
    () => CampaignViewmodel(),
  );
  getIt.registerLazySingleton<CompaignDetailViewModel>(
    () => CompaignDetailViewModel(),
  );
  getIt.registerLazySingleton<BottomNavViewmodel>(
    () => BottomNavViewmodel(),
  );
}
