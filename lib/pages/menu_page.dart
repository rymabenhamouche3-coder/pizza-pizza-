
import 'package:flutter/material.dart';
import 'panier_page.dart';
import 'detail_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final List<Map<String, dynamic>> panier = [];

  void ajouterProduit(String nom, double prix) {
    setState(() {
      panier.add({
        'nom': nom,
        'prix': prix,
      });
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
                    panier: panier,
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
          produit('Pizza pepperoni', 12.99),
          produit('Pizza fromage', 11.99),
          produit('Pizza poulet BBQ', 13.99),
          produit('Pizza végétarienne', 11.99),
        ],
      ),
    );
  }

  Widget produit(String nom, double prix) {
    return Card(
      color: Colors.orange.shade50,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(
                nom: nom,
                prix: prix,
              ),
            ),
          );
        },
        leading: const Icon(
          Icons.local_pizza,
          color: Colors.orange,
          size: 40,
        ),
        title: Text(nom),
        subtitle: Text('${prix.toStringAsFixed(2)} \$'),
        trailing: IconButton(
          icon: const Icon(
            Icons.add_shopping_cart,
            color: Colors.orange,
          ),
          onPressed: () {
            ajouterProduit(nom, prix);
          },
        ),
      ),
    );
  }
}
