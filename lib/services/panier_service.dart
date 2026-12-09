
class PanierService {
  static final PanierService _instance = PanierService._interne();

  factory PanierService() {
    return _instance;
  }

  PanierService._interne();

  final List<Map<String, dynamic>> panier = [];

  void ajouterProduit(String nom, double prix) {
    panier.add({
      'nom': nom,
      'prix': prix,
    });
  }

  void supprimerProduit(int index) {
    panier.removeAt(index);
  }

  double calculerTotal() {
    double total = 0;

    for (final produit in panier) {
      total += (produit['prix'] as num).toDouble();
    }

    return total;
  }

  void viderPanier() {
    panier.clear();
  }
}
