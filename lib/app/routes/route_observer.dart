import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

class AppRouteObserver extends AutoRouterObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    debugPrint(
        '***** Route - Start *****\nNavigate to "${route.settings.name}"  \nArguments: ${route.data?.args}\n*****  Route - End  *****');
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    debugPrint(
        '*****\nReplace Navigate to "${newRoute?.settings.name}"  \nArguments: ${newRoute?.data?.args}\n*****');
  }

  // @override
  // void didPop(Route route, Route? previousRoute) {
  //   debugPrint('Route pop: ${route.settings.name}');
  //   super.didPop(route, previousRoute);
  // }

  /// Only override to observer tab routes
  // @override
  // void didInitTabRoute(TabPageRoute route, TabPageRoute? previousRoute) {
  //   print('Tab route visited: ${route.name}');
  // }
  // @override
  // void didChangeTabRoute(TabPageRoute route, TabPageRoute previousRoute) {
  //   print('Tab route re-visited: ${route.name}');
  // }
}
