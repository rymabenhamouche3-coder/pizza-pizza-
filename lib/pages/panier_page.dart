import 'package:flutter/material.dart';

class PanierPage extends StatefulWidget {
  final List<Map<String, dynamic>> panier;

  const PanierPage({super.key, required this.panier});

  @override
  State<PanierPage> createState() => _PanierPageState();
}

class _PanierPageState extends State<PanierPage> {
  double calculerTotal() {
    double total = 0;

    for (var produit in widget.panier) {
      total += (produit['prix'] as num).toDouble();
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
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
            child: widget.panier.isEmpty
                ? const Center(
                    child: Text('Votre panier est vide'),
                  )
                : ListView.builder(
                    itemCount: widget.panier.length,
                    itemBuilder: (context, index) {
                      final produit = widget.panier[index];

                      return Card(
                        color: Colors.orange.shade50,
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          leading: const Icon(
                            Icons.local_pizza,
                            color: Colors.orange,
                          ),
                          title: Text(produit['nom']),
                          subtitle: Text(
                            '${produit['prix']} \$',
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              setState(() {
                                widget.panier.removeAt(index);
                              });
                            },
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
        ],
      ),
    );
  }
}