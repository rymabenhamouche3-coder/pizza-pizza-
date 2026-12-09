
import 'package:flutter/material.dart';
import '../services/panier_service.dart';
import 'panier_page.dart';
import 'detail_page.dart';

class CategoriePage extends StatelessWidget {
  final String titre;
  final List<String> produits;
  final IconData icone;

  const CategoriePage({
    super.key,
    required this.titre,
    required this.produits,
    required this.icone,
  });

  static const Map<String, double> prixProduits = {
    'Pizza et boisson': 15.99,
    'Pizza et ailes de poulet': 19.99,
    'Combo familial': 29.99,
    'Coca-Cola': 2.49,
    'Sprite': 2.49,
    'Fanta': 2.49,
    'Eau': 1.99,
    'Brownie': 3.49,
    'Biscuits': 2.99,
    'Gâteau au chocolat': 4.99,
  };

  @override
  Widget build(BuildContext context) {
    final panierService = PanierService();

    return Scaffold(
      appBar: AppBar(
        title: Text(titre),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PanierPage(
                    panier: panierService.panier,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: produits.length,
        itemBuilder: (context, index) {
          final nom = produits[index];
          final prix = prixProduits[nom];

          return Card(
            color: Colors.orange.shade50,
            margin: const EdgeInsets.all(10),
            child: ListTile(
              onTap: prix == null
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(
                            nom: nom,
                            prix: prix,
                            icone: icone,
                          ),
                        ),
                      );
                    },
              leading: Icon(
                icone,
                color: Colors.orange,
                size: 40,
              ),
              title: Text(nom),
              subtitle: Text(
                prix == null
                    ? 'Prix indisponible'
                    : '${prix.toStringAsFixed(2)} \$',
              ),
              trailing: IconButton(
                icon: const Icon(
                  Icons.add_shopping_cart,
                  color: Colors.orange,
                ),
                onPressed: prix == null
                    ? null
                    : () {
                        panierService.ajouterProduit(
                          nom,
                          prix,
                        );

                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          SnackBar(
                            content: Text(
                              '$nom ajouté au panier',
                            ),
                            duration: const Duration(
                              seconds: 1,
                            ),
                          ),
                        );
                      },
              ),
            ),
          );
        },
      ),
    );
  }
}
