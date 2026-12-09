
import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String nom;
  final double prix;
  final IconData icone;

  const DetailPage({
    super.key,
    required this.nom,
    required this.prix,
    this.icone = Icons.local_pizza,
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
            Icon(
              icone,
              size: 100,
              color: Colors.orange,
            ),
            const SizedBox(height: 20),
            Text(
              nom,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              '${prix.toStringAsFixed(2)} \$',
              style: const TextStyle(
                fontSize: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
