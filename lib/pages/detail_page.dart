import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String nom;
  final double prix;

  const DetailPage({
    super.key,
    required this.nom,
    required this.prix,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.local_pizza,
              size: 100,
              color: Colors.orange,
            ),
            const SizedBox(height: 20),
            Text(
              nom,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 10),
            Text(
              '${prix.toStringAsFixed(2)} \$',
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}