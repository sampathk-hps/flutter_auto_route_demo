import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auto_route_demo/app/routes/navigation_service.dart';
import 'package:flutter_auto_route_demo/models/book.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body: SafeArea(
        child: Center(
          child: ElevatedButton(
            onPressed: () async {
              var result = await NavigationService.navigateToBookDetails(
                context,
                bookData: Book(id: 1, name: 'New Book'),
              );
              debugPrint('Result received: $result');
            },
            child: const Text('Go To Book Details'),
          ),
        ),
      ),
    );
  }
}
