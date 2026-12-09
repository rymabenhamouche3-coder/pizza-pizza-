
import 'package:flutter/material.dart';
import 'paiement_page.dart';

class PanierPage extends StatefulWidget {
  final List<Map<String, dynamic>> panier;

  const PanierPage({
    super.key,
    required this.panier,
  });

  @override
  State<PanierPage> createState() => _PanierPageState();
}

class _PanierPageState extends State<PanierPage> {
  double calculerTotal() {
    double total = 0;

    for (final produit in widget.panier) {
      total += (produit['prix'] as num).toDouble();
    }

    return total;
  }

  List<Map<String, dynamic>> regrouperProduits() {
    final List<Map<String, dynamic>> produits = [];

    for (final produit in widget.panier) {
      final index = produits.indexWhere(
        (p) =>
            p['nom'] == produit['nom'] &&
            p['prix'] == produit['prix'],
      );

      if (index == -1) {
        produits.add({
          'nom': produit['nom'],
          'prix': produit['prix'],
          'quantite': 1,
        });
      } else {
        produits[index]['quantite']++;
      }
    }

    return produits;
  }

  void augmenterQuantite(Map<String, dynamic> produit) {
    setState(() {
      widget.panier.add({
        'nom': produit['nom'],
        'prix': produit['prix'],
      });
    });
  }

  void diminuerQuantite(Map<String, dynamic> produit) {
    final index = widget.panier.indexWhere(
      (p) =>
          p['nom'] == produit['nom'] &&
          p['prix'] == produit['prix'],
    );

    if (index != -1) {
      setState(() {
        widget.panier.removeAt(index);
      });
    }
  }

  void supprimerProduit(Map<String, dynamic> produit) {
    setState(() {
      widget.panier.removeWhere(
        (p) =>
            p['nom'] == produit['nom'] &&
            p['prix'] == produit['prix'],
      );
    });
  }

  Future<void> commander() async {
    final confirmation = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => PaiementPage(
          panier: widget.panier,
        ),
      ),
    );

    if (!mounted) return;

    if (confirmation == true) {
      setState(() {
        widget.panier.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Votre commande a été enregistrée avec succès !',
          ),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final produits = regrouperProduits();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon panier'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: produits.isEmpty
                ? const Center(
                    child: Text('Votre panier est vide'),
                  )
                : ListView.builder(
                    itemCount: produits.length,
                    itemBuilder: (context, index) {
                      final produit = produits[index];
                      final prix =
                          (produit['prix'] as num).toDouble();
                      final quantite =
                          produit['quantite'] as int;

                      return Card(
                        color: Colors.orange.shade50,
                        margin: const EdgeInsets.all(10),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            children: [
                              ListTile(
                                leading: const Icon(
                                  Icons.shopping_bag,
                                  color: Colors.orange,
                                ),
                                title: Text(produit['nom']),
                                subtitle: Text(
                                  '${prix.toStringAsFixed(2)} \$ / unité',
                                ),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    supprimerProduit(produit);
                                  },
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.remove_circle,
                                      color: Colors.orange,
                                    ),
                                    onPressed: () {
                                      diminuerQuantite(produit);
                                    },
                                  ),
                                  Text(
                                    '$quantite',
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.add_circle,
                                      color: Colors.orange,
                                    ),
                                    onPressed: () {
                                      augmenterQuantite(produit);
                                    },
                                  ),
                                  const SizedBox(width: 20),
                                  Text(
                                    '${(prix * quantite).toStringAsFixed(2)} \$',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              'Total : ${calculerTotal().toStringAsFixed(2)} \$',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed:
                  widget.panier.isEmpty ? null : commander,
              child: const Text(
                'Commander',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
