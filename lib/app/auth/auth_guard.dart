import 'package:auto_route/auto_route.dart';
import 'package:flutter_auto_route_demo/app/routes/routes.gr.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    // the navigation is paused until resolver.next() is called with either
    // true to resume/continue navigation or false to abort navigation
    SharedPreferences preferences = await SharedPreferences.getInstance();
    bool authenticated = preferences.getBool('isLoggedIn') ?? false;

    if (authenticated) {
      // if user is authenticated we continue
      resolver.next(true);
    } else {
      // we redirect the user to our login page
      // tip: use resolver.redirect to have the redirected route
      // automatically removed from the stack when the resolver is completed
      // resolver.redirect(LoginRoute(onResult: (success) {
      //   // if success == true the navigation will be resumed
      //   // else it will be aborted
      //   resolver.next(success);
      // }));
      resolver.redirect(const LoginRoute());
    }
  }
}
