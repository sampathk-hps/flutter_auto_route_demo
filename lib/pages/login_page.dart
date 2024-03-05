import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auto_route_demo/app/auth/auth_provider.dart';
import 'package:flutter_auto_route_demo/app/routes/navigation_service.dart';
import 'package:provider/provider.dart';

@RoutePage()
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: SafeArea(
        child: Center(
          child: ElevatedButton(
            onPressed: () async {
              authProvider.login();
              NavigationService.navigateToHome(context);
            },
            child: const Text('LOGIN'),
          ),
        ),
      ),
    );
  }
}
