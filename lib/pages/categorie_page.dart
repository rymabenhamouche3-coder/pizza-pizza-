import 'package:flutter/material.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titre),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: produits.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.orange.shade50,
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(
                icone,
                color: Colors.orange,
              ),
              title: Text(produits[index]),
            ),
          );
        },
      ),
    );
  }
}