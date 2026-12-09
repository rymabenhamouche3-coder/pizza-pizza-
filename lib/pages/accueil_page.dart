
import 'package:flutter/material.dart';
import 'menu_page.dart';
import 'categorie_page.dart';
import 'panier_page.dart';
import '../services/panier_service.dart';

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    final panierService = PanierService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('PIZZA PIZZA'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            tooltip: 'Mon panier',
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
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Icon(
                Icons.local_pizza,
                size: 80,
                color: Colors.orange,
              ),
              const SizedBox(height: 20),
              const Text(
                'Bienvenue chez Pizza Pizza',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Des pizzas fraîches, près de chez vous !',
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: 500,
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  children: [
                    categorie(
                      context,
                      'Menu',
                      Icons.local_pizza,
                      const MenuPage(),
                    ),
                    categorie(
                      context,
                      'Combos',
                      Icons.fastfood,
                      const CategoriePage(
                        titre: 'Combos',
                        produits: [
                          'Pizza et boisson',
                          'Pizza et ailes de poulet',
                          'Combo familial',
                        ],
                        icone: Icons.fastfood,
                      ),
                    ),
                    categorie(
                      context,
                      'Boissons',
                      Icons.local_drink,
                      const CategoriePage(
                        titre: 'Boissons',
                        produits: [
                          'Coca-Cola',
                          'Sprite',
                          'Fanta',
                          'Eau',
                        ],
                        icone: Icons.local_drink,
                      ),
                    ),
                    categorie(
                      context,
                      'Desserts',
                      Icons.cake,
                      const CategoriePage(
                        titre: 'Desserts',
                        produits: [
                          'Brownie',
                          'Biscuits',
                          'Gâteau au chocolat',
                        ],
                        icone: Icons.cake,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Mon panier'),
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
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget categorie(
    BuildContext context,
    String titre,
    IconData icone,
    Widget page,
  ) {
    return Card(
      color: Colors.orange.shade50,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => page,
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icone,
              size: 45,
              color: Colors.orange,
            ),
            const SizedBox(height: 10),
            Text(
              titre,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
