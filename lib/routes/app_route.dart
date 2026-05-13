import 'package:bot_toast/bot_toast.dart';
import 'package:go_router/go_router.dart';
import 'package:media_alacarte_assignment/core/constants/parameter_key_constants.dart';
import 'package:media_alacarte_assignment/routes/route_cancellation_observer.dart';
import 'package:media_alacarte_assignment/routes/route_constants.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/compaign_detail_screen.dart';
import 'package:media_alacarte_assignment/views/home_screen/home_screen.dart';
import 'package:media_alacarte_assignment/views/spend_summary/spend_summary.dart';

class AppRoute {
  static final GoRouter router = GoRouter(
    initialLocation: RouteConstants.home,
    observers: [BotToastNavigatorObserver(), RouteCancellationObserver()],
    errorBuilder: (_, _) {
        return const HomeScreen();
      },
    routes: <RouteBase>[
       GoRoute(
          path: RouteConstants.home,
          name: RouteConstants.home,
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: RouteConstants.campaignDetails,
          name: RouteConstants.campaignDetails,
          builder: (context, state) {
            final data = state.extra as Map<String, dynamic>?;
            return CompaignDetailScreen(compaign: data?[ParameterKeyConstants.campaignDetail]);
          },
        ),
        GoRoute(
          path: RouteConstants.spendSummary,
          name: RouteConstants.spendSummary,
          builder: (context, state) => const SpendSummary(),
        ),
    ],
  );
}
