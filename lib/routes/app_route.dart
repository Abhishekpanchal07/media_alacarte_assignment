import 'package:bot_toast/bot_toast.dart';
import 'package:go_router/go_router.dart';
import 'package:media_alacarte_assignment/routes/route_cancellation_observer.dart';

class AppRoute {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    observers: [BotToastNavigatorObserver(), RouteCancellationObserver()],
    routes: <RouteBase>[
      
    ],
  );
}
