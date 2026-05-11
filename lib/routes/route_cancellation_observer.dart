import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/data/data_source/api_service.dart';

class RouteCancellationObserver extends NavigatorObserver {
  @override
  void didPop(Route route, Route? previousRoute) {
    ApiService.instance.cancelRouteScopedRequests();
    super.didPop(route, previousRoute);
  }

  @override
  void didPush(Route route, Route? previousRoute) {
    ApiService.instance.cancelRouteScopedRequests();
    super.didPush(route, previousRoute);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    ApiService.instance.cancelRouteScopedRequests();
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }

}

