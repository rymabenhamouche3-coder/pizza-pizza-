
import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../services/panier_service.dart';
import 'panier_page.dart';
import 'detail_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final PanierService panierService = PanierService();

  final List<Produit> produits = [
    Produit(nom: 'Pizza pepperoni', prix: 12.99),
    Produit(nom: 'Pizza fromage', prix: 11.99),
    Produit(nom: 'Pizza poulet BBQ', prix: 13.99),
    Produit(nom: 'Pizza végétarienne', prix: 11.99),
  ];

  void ajouterProduit(String nom, double prix) {
    setState(() {
      panierService.ajouterProduit(nom, prix);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$nom ajouté au panier'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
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
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: Text(
              'Nos pizzas',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 20),
          ...produits.map((p) => produit(p)),
        ],
      ),
    );
  }

  Widget produit(Produit p) {
    return Card(
      color: Colors.orange.shade50,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(
                nom: p.nom,
                prix: p.prix,
              ),
            ),
          );
        },
        leading: const Icon(
          Icons.local_pizza,
          color: Colors.orange,
          size: 40,
        ),
        title: Text(p.nom),
        subtitle: Text('${p.prix.toStringAsFixed(2)} \$'),
        trailing: IconButton(
          icon: const Icon(
            Icons.add_shopping_cart,
            color: Colors.orange,
          ),
          onPressed: () {
            ajouterProduit(p.nom, p.prix);
          },
        ),
      ),
    );
  }
}
