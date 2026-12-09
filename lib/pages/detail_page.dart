
import 'package:flutter/material.dart';
import '../services/panier_service.dart';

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
    final panierService = PanierService();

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
            const SizedBox(height: 30),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Ajouter au panier'),
              onPressed: () {
                panierService.ajouterProduit(nom, prix);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$nom ajouté au panier'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
