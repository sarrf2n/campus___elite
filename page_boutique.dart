import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';
const produits = [
  (Icons.cake, 'Gâteaux maison', '2 500 FCFA', 'Awa'),
  (Icons.checkroom, 'T-shirts brodés', '5 000 FCFA', 'Moussa'),
  (Icons.print, 'Impression de TD', '100 FCFA / page', 'Fatou'),
  (Icons.spa, 'Huiles parfumées', '3 000 FCFA', 'F2N'),
];
class PageBoutique extends StatefulWidget {
  const PageBoutique({super.key});
  @override
  State<PageBoutique> createState() => _PageBoutiqueState();
}
class _PageBoutiqueState extends State<PageBoutique> {
  final List<int> panier = [];
  String recherche = '';
  void _voirPanier() {
    showModalBottomSheet<void>(context: context, isScrollControlled: true, builder: (ctx) => SafeArea(child: Padding(
      padding: const EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('Mon panier (${panier.length})', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        if (panier.isEmpty) const Text('Le panier est vide.'),
        for (final i in panier) ListTile(title: Text(produits[i].$2), subtitle: Text(produits[i].$3)),
        const Text('Panier de démonstration : aucune commande en ligne.'),
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Fermer')),
      ]))));
  }
  @override
  Widget build(BuildContext context) {
    final indices = List.generate(produits.length, (i) => i).where((i) => produits[i].$2.toLowerCase().contains(recherche.toLowerCase())).toList();
    return CadrePage(titre: 'Boutique', corps: Column(children: [
      Padding(padding: const EdgeInsets.all(10), child: Row(children: [
        Expanded(child: TextField(onChanged: (v) => setState(() => recherche = v),
          decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Rechercher un produit', border: OutlineInputBorder()))),
        IconButton(tooltip: 'Voir le panier', onPressed: _voirPanier, icon: Badge(label: Text('${panier.length}'), child: const Icon(Icons.shopping_cart))),
      ])),
      Expanded(child: LayoutBuilder(builder: (ctx, box) => GridView.builder(
        padding: const EdgeInsets.all(10), itemCount: indices.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: box.maxWidth < 340 ? 1 : 2,
          mainAxisSpacing: 10, crossAxisSpacing: 10, mainAxisExtent: 225),
        itemBuilder: (ctx, pos) {
          final i = indices[pos];
          final (icone, nom, prix, vendeur) = produits[i];
          return Card(color: Colors.white, child: Padding(padding: const EdgeInsets.all(10), child: Column(
            mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icone, size: 43, color: const Color(0xFFE5626F)), const SizedBox(height: 8),
              Text(nom, maxLines: 2, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(prix), Text('par $vendeur', style: const TextStyle(fontSize: 12)),
              const SizedBox(height: 8),
              FilledButton(style: FilledButton.styleFrom(backgroundColor: bleuEsmt), onPressed: () {
                setState(() => panier.add(i));
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$nom ajouté au panier')));
              }, child: const Text('Ajouter')),
            ])));
        },
      ))),
    ]));
  }
}
