import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auto_route_demo/app/auth/auth_provider.dart';
import 'package:flutter_auto_route_demo/app/routes/navigation_service.dart';
import 'package:flutter_auto_route_demo/models/book.dart';
import 'package:provider/provider.dart';

@RoutePage<bool>()
class BookDetailsPage extends StatelessWidget {
  const BookDetailsPage({super.key, required this.book, this.author});

  final Book book;
  final String? author;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Details Page'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Book ID: ${book.id}'),
              Text('Book Name: ${book.name}'),
              Text('Book description: ${book.desc}'),
              Text('Book Author: $author'),
              const Divider(),
              ElevatedButton(
                onPressed: () {
                  NavigationService.navigateBackWithBoolData(
                    context,
                    data: true,
                  );
                },
                child: const Text('Go Back'),
              ),
              const Divider(),
              ElevatedButton(
                onPressed: () async {
                  authProvider.logout();
                  NavigationService.navigateLogout(context);
                },
                child: const Text('LOGOUT'),
              ),
              const Divider(),
            ],
          ),
        ),
      ),
    );
  }
}
