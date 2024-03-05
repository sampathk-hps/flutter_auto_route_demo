import 'package:flutter/material.dart';
import 'package:flutter_auto_route_demo/app/auth/auth_provider.dart';
import 'package:flutter_auto_route_demo/app/routes/route_observer.dart';
import 'package:flutter_auto_route_demo/app/routes/routes.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: MyApp(),
    ),
  );
  // runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    // final authProvider = Provider.of<AuthProvider>(context);

    return MaterialApp.router(
      routerConfig: _appRouter.config(
        // reevaluateListenable: authProvider,
        navigatorObservers: () => [AppRouteObserver()],
      ),
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
    );
  }
}
