
import 'package:flutter/material.dart';

class PaiementPage extends StatefulWidget {
  final List<Map<String, dynamic>> panier;

  const PaiementPage({
    super.key,
    required this.panier,
  });

  @override
  State<PaiementPage> createState() => _PaiementPageState();
}

class _PaiementPageState extends State<PaiementPage> {
  String modePaiement = 'Carte bancaire';

  double calculerTotal() {
    double total = 0;

    for (final produit in widget.panier) {
      total += (produit['prix'] as num).toDouble();
    }

    return total;
  }

  void confirmerPaiement() {
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paiement'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Résumé de la commande',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ...widget.panier.map(
            (produit) => Card(
              color: Colors.orange.shade50,
              child: ListTile(
                title: Text(produit['nom']),
                trailing: Text(
                  '${(produit['prix'] as num).toStringAsFixed(2)} \$',
                ),
              ),
            ),
          ),
          const Divider(),
          Text(
            'Total : ${calculerTotal().toStringAsFixed(2)} \$',
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 30),
          const Text(
            'Mode de paiement',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          DropdownButton<String>(
            value: modePaiement,
            isExpanded: true,
            items: const [
              DropdownMenuItem(
                value: 'Carte bancaire',
                child: Text('Carte bancaire'),
              ),
              DropdownMenuItem(
                value: 'Espèces à la livraison',
                child: Text('Espèces à la livraison'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  modePaiement = value;
                });
              }
            },
          ),
          const SizedBox(height: 20),
          const Text(
            'Paiement simulé - Projet étudiant',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
            ),
            onPressed: widget.panier.isEmpty
                ? null
                : confirmerPaiement,
            icon: const Icon(Icons.payment),
            label: const Text('Confirmer la commande'),
          ),
        ],
      ),
    );
  }
}
