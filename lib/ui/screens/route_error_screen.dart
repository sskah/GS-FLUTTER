import 'package:flutter/material.dart';

class RouteErrorScreen extends StatelessWidget {
  final String message;

  const RouteErrorScreen({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Erro de navegacao')),
      body: Center(child: Text(message)),
    );
  }
}
