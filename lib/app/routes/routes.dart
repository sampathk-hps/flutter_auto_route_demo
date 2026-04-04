import 'package:auto_route/auto_route.dart';
import 'package:flutter_auto_route_demo/app/auth/auth_guard.dart';
import 'package:flutter_auto_route_demo/app/routes/routes.gr.dart';

/// Link: https://github.com/Milad-Akarie/auto_route_library/blob/master/README.md
///
/// To create a route:
/// 1. Add "@RoutePage()" / "@RoutePage<T>()" to the new page's widget (Ex: MyPage)
/// 2. Run: "dart run build_runner build"
/// 3. Include generated route (MyRoute) to the below list

@AutoRouterConfig()
class AppRouter extends $AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: LoginRoute.page,
          keepHistory: false,
        ),
        AutoRoute(
          path: '/home',
          page: HomeRoute.page,
          initial: true,
          guards: [AuthGuard()],
        ),
        AutoRoute(
          path: '/book-details',
          page: BookDetailsRoute.page,
          guards: [AuthGuard()],
        ),
      ];
}
