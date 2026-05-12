import 'package:media_alacarte_assignment/core/di/di_setup.dart';
import 'package:media_alacarte_assignment/core/viewmodel/bottom_nav_viewmodel.dart';
import 'package:provider/provider.dart';

class BottomNavProvider {
  static ChangeNotifierProvider<BottomNavViewmodel> provide() {
    return ChangeNotifierProvider<BottomNavViewmodel>(
      create: (context) => getIt<BottomNavViewmodel>(),
      //child: BottomNavScreen(),
    );
  }
}