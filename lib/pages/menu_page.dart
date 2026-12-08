
import 'package:flutter/material.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Nos pizzas',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          produit('Pizza pepperoni', '12.99 \$'),
          produit('Pizza fromage', '11.99 \$'),
          produit('Pizza poulet BBQ', '13.99 \$'),
          produit('Pizza végétarienne', '11.99 \$'),
        ],
      ),
    );
  }

  Widget produit(String nom, String prix) {
    return Card(
      color: Colors.orange.shade50,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: const Icon(
          Icons.local_pizza,
          size: 45,
          color: Colors.orange,
        ),
        title: Text(
          nom,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(prix),
        trailing: const Icon(
          Icons.add_shopping_cart,
          color: Colors.orange,
        ),
      ),
    );
  }
}
