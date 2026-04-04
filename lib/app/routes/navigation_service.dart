import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auto_route_demo/app/routes/routes.gr.dart';
import 'package:flutter_auto_route_demo/models/book.dart';

/// Add all the navigation functions here

final class NavigationService {
  /// Function to navigate to LoginPage
  static Future<void> navigateLogout(BuildContext context) async {
    context.router.popUntilRoot();
    await context.router.replace(const LoginRoute());
  }

  static Future<bool> navigateBack(BuildContext context) async {
    return await context.router.pop();
  }

  static Future<bool> navigateBackWithBoolData(BuildContext context,
      {required bool data}) async {
    return await context.router.pop<bool>(data);
  }

  static Future<bool> navigateBackWithStringData(BuildContext context,
      {required String data}) async {
    return await context.router.pop<String>(data);
  }

  /// Function to navigate to HomePage
  static Future<void> navigateToHome(BuildContext context) async {
    await context.router.replace(const HomeRoute());
  }

  /// Function to navigate to BookDetailsPage
  static Future<bool> navigateToBookDetails(BuildContext context,
      {required Book bookData}) async {
    var result = await context.router.push<bool>(
      BookDetailsRoute(
        book: bookData,
      ),
    );
    return result ?? false;
  }
}
